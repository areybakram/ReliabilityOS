import 'dart:convert';
import 'dart:io';

import 'package:feature_seal/feature_seal.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

const _openApi = '''
openapi: 3.1.0
paths:
  /v1/ping:
    get:
      operationId: ping
      responses:
        '200':
          description: ok
          content:
            application/json:
              schema:
                \$ref: '#/components/schemas/Pong'
  /v1/other:
    get:
      operationId: other
      responses:
        '200':
          description: ok
          content:
            application/json:
              schema:
                \$ref: '#/components/schemas/Other'
components:
  schemas:
    Pong:
      type: object
      properties:
        ok: {type: boolean}
    Other:
      type: object
      properties:
        value: {type: string}
''';

late Directory _tempDir;

void main() {
  late Directory temp;
  late SealEngine engine;

  setUp(() {
    temp = Directory.systemTemp.createTempSync('feature_seal_test_');
    _tempDir = temp;
    engine = SealEngine(temp.path);
  });

  tearDown(() {
    if (temp.existsSync()) {
      temp.deleteSync(recursive: true);
    }
  });

  test('reseals a feature and detects content drift after normalising line endings', () {
    _write('docs/agent/seal-config.yaml', 'managed_roots:\n  - src\n');
    _write('docs/agent/features/demo.yaml', _manifest(id: 'demo'));
    _write('src/a.txt', 'hello\r\nworld\r\n');
    _write('api/openapi.yaml', _openApi);

    engine.reseal('demo', 'initial seal');
    final fresh = engine.check();
    expect(fresh.issues, isEmpty);
    expect(fresh.features.single.fileCount, 1);

    _write('src/a.txt', 'hello\nworld\n');
    expect(engine.check().issues, isEmpty);

    _write('src/a.txt', 'hello\nworld\nchanged\n');
    final drift = engine.check();
    expect(drift.ok, isFalse);
    expect(drift.issues.single, contains('seal mismatch'));

    engine.reseal('demo', 'intentional content change');
    expect(engine.check().ok, isTrue);
    expect(
      File(p.join(temp.path, 'docs/agent/SEALS_CHANGELOG.md'))
          .readAsStringSync(),
      contains('intentional content change'),
    );
  });

  test('operation fingerprints ignore unrelated operations but follow referenced schemas', () {
    _write('docs/agent/seal-config.yaml', 'managed_roots:\n  - src\n');
    _write('docs/agent/features/demo.yaml', _manifest(id: 'demo'));
    _write('src/a.txt', 'hello\n');
    _write('api/openapi.yaml', _openApi);

    engine.reseal('demo', 'initial seal');
    _write(
      'api/openapi.yaml',
      _openApi.replaceFirst('value: {type: string}', 'value: {type: integer}'),
    );
    expect(engine.check().ok, isTrue);

    _write(
      'api/openapi.yaml',
      _openApi.replaceFirst(
        'ok: {type: boolean}',
        'ok: {type: boolean}\n        detail: {type: string}',
      ),
    );
    expect(engine.check().ok, isFalse);
  });

  test('reports files with no owner and refuses to reseal around them', () {
    _write(
      'docs/agent/seal-config.yaml',
      'managed_roots:\n  - src\n  - other\n',
    );
    Directory(p.join(temp.path, 'other')).createSync();
    _write('docs/agent/features/demo.yaml', _manifest(id: 'demo'));
    _write('src/a.txt', 'hello\n');
    _write('api/openapi.yaml', _openApi);

    engine.reseal('demo', 'initial seal');
    _write('other/unowned.txt', 'new file\n');

    final result = engine.check();
    expect(result.ok, isFalse);
    expect(result.issues, contains('unowned managed file: other/unowned.txt'));
    expect(
      () => engine.reseal('demo', 'try to hide unowned file'),
      throwsA(isA<SealToolException>()),
    );
  });

  test('seals session files and blocks silent rewrites', () {
    _write('docs/agent/seal-config.yaml', 'managed_roots:\n  - src\n');
    _write('docs/agent/features/demo.yaml', _manifest(id: 'demo'));
    _write('src/a.txt', 'hello\n');
    _write('api/openapi.yaml', _openApi);
    _write('docs/agent/sessions/S-0001-test.md', '# Session\n');

    final digest = engine.sealSession('docs/agent/sessions/S-0001-test.md');
    expect(digest, hasLength(64));
    final hashes = File(p.join(temp.path, 'docs/agent/SESSIONS.sha256'))
        .readAsStringSync();
    expect(hashes, contains('$digest  docs/agent/sessions/S-0001-test.md'));

    _write('docs/agent/sessions/S-0001-test.md', '# Session\ncorrected\n');
    expect(
      () => engine.sealSession('docs/agent/sessions/S-0001-test.md'),
      throwsA(isA<SealToolException>()),
    );
    final replacement = engine.sealSession(
      'docs/agent/sessions/S-0001-test.md',
      replace: true,
    );
    expect(replacement, isNot(digest));
    final recorded = File(p.join(temp.path, 'docs/agent/SESSIONS.sha256'))
        .readAsLinesSync()
        .where((line) => line.contains('S-0001-test.md'))
        .toList();
    expect(recorded, hasLength(1));
    expect(recorded.single, contains(replacement));
  });

  test('impact follows feature dependencies after a committed change', () {
    _write('docs/agent/seal-config.yaml', 'managed_roots:\n  - src\n  - app\n');
    _write('docs/agent/features/demo.yaml', _manifest(id: 'demo'));
    _write(
      'docs/agent/features/app.yaml',
      _manifest(id: 'app', owns: ['app'], dependsOn: ['demo']),
    );
    _write('src/a.txt', 'hello\n');
    _write('app/main.txt', 'app\n');
    _write('api/openapi.yaml', _openApi);

    engine.reseal('demo', 'initial seal');
    engine.reseal('app', 'initial seal');
    _git(['init', '-q']);
    _git(['config', 'user.email', 'test@example.invalid']);
    _git(['config', 'user.name', 'Feature Seal Test']);
    _git(['add', '.']);
    _git(['commit', '-q', '-m', 'initial']);

    _write('src/a.txt', 'hello changed\n');
    _git(['add', 'src/a.txt']);
    _git(['commit', '-q', '-m', 'change demo']);

    final impact = engine.analyzeImpact(from: 'HEAD~1', to: 'HEAD');
    expect(
      impact.affected.map((manifest) => manifest.id),
      containsAll(<String>['demo', 'app']),
    );
    expect(impact.unownedChangedFiles, isEmpty);
  });

  test('rejects dependency cycles', () {
    _write('docs/agent/seal-config.yaml', 'managed_roots:\n  - src\n  - app\n');
    _write(
      'docs/agent/features/demo.yaml',
      _manifest(id: 'demo', dependsOn: ['app']),
    );
    _write(
      'docs/agent/features/app.yaml',
      _manifest(id: 'app', owns: ['app'], dependsOn: ['demo']),
    );
    _write('src/a.txt', 'hello\n');
    _write('app/main.txt', 'app\n');
    _write('api/openapi.yaml', _openApi);

    expect(() => engine.check(), throwsA(isA<SealToolException>()));
  });
}

String _manifest({
  required String id,
  List<String> owns = const ['src'],
  List<String> dependsOn = const [],
}) {
  final buffer = StringBuffer()
    ..writeln('id: $id')
    ..writeln('title: $id feature')
    ..writeln('owns:');
  for (final path in owns) {
    buffer.writeln('  - $path');
  }
  buffer
    ..writeln('contracts:')
    ..writeln('  - file: api/openapi.yaml')
    ..writeln('    operations:')
    ..writeln('      - GET /v1/ping');
  if (dependsOn.isEmpty) {
    buffer.writeln('depends_on: []');
  } else {
    buffer.writeln('depends_on:');
    for (final dependency in dependsOn) {
      buffer.writeln('  - $dependency');
    }
  }
  buffer
    ..writeln('tests:')
    ..writeln('  - dart test');
  return buffer.toString();
}

void _write(String relative, String content) {
  final file = File(p.join(_tempDir.path, relative));
  file.parent.createSync(recursive: true);
  file.writeAsStringSync(content);
}

void _git(List<String> arguments) {
  final result = Process.runSync(
    'git',
    arguments,
    workingDirectory: _tempDir.path,
    stdoutEncoding: utf8,
    stderrEncoding: utf8,
  );
  if (result.exitCode != 0) {
    fail('git ${arguments.join(' ')} failed: ${result.stderr}');
  }
}
