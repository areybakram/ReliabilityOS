library;

import 'dart:collection';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

class SealToolException implements Exception {
  const SealToolException(this.message);

  final String message;

  @override
  String toString() => message;
}

class FeatureSummary {
  const FeatureSummary({
    required this.id,
    required this.title,
    required this.seal,
    required this.fileCount,
    required this.contractCount,
  });

  final String id;
  final String title;
  final String seal;
  final int fileCount;
  final int contractCount;
}

class SealCheckResult {
  const SealCheckResult({required this.features, required this.issues});

  final List<FeatureSummary> features;
  final List<String> issues;

  bool get ok => issues.isEmpty;
}

class ImpactResult {
  const ImpactResult({
    required this.changedFiles,
    required this.affected,
    required this.unownedChangedFiles,
  });

  final List<String> changedFiles;
  final List<FeatureManifest> affected;
  final List<String> unownedChangedFiles;
}

class FeatureManifest {
  const FeatureManifest({
    required this.id,
    required this.title,
    required this.owns,
    required this.contracts,
    required this.dependsOn,
    required this.tests,
  });

  final String id;
  final String title;
  final List<String> owns;
  final List<ContractSpec> contracts;
  final List<String> dependsOn;
  final List<String> tests;
}

class ContractSpec {
  const ContractSpec({
    required this.file,
    required this.whole,
    required this.operations,
  });

  final String file;
  final bool whole;
  final List<String> operations;
}

class _ComputedFeature {
  const _ComputedFeature({
    required this.manifest,
    required this.files,
    required this.contracts,
    required this.aggregate,
    required this.document,
  });

  final FeatureManifest manifest;
  final SplayTreeMap<String, String> files;
  final List<Map<String, Object?>> contracts;
  final String aggregate;
  final Map<String, Object?> document;
}

class _Context {
  const _Context({
    required this.config,
    required this.manifests,
    required this.repoFiles,
    required this.owners,
    required this.computed,
    required this.unowned,
  });

  final String config;
  final List<FeatureManifest> manifests;
  final List<String> repoFiles;
  final Map<String, String> owners;
  final Map<String, _ComputedFeature> computed;
  final List<String> unowned;
}

class SealEngine {
  SealEngine(String rootPath) : root = p.normalize(p.absolute(rootPath));

  final String root;

  static const _schemaVersion = 1;
  static const _configPath = 'docs/agent/seal-config.yaml';
  static const _featuresDir = 'docs/agent/features';
  static const _sealsDir = 'docs/agent/seals';
  static const _changelogPath = 'docs/agent/SEALS_CHANGELOG.md';
  static const _sessionHashesPath = 'docs/agent/SESSIONS.sha256';
  static final RegExp _manifestId = RegExp(r'^[a-z0-9_]+(?:\.[a-z0-9_]+)*$');
  static final RegExp _sessionLine = RegExp(r'^([0-9a-f]{64})  (.+)$');
  static const _excludedDirectories = <String>{
    '.git',
    '.dart_tool',
    '.idea',
    '.gradle',
    '.pub-cache',
    '.symlinks',
    '.vscode',
    '__pycache__',
    'build',
    'coverage',
    'ephemeral',
    'Pods',
    'xcuserdata',
  };

  SealCheckResult check() {
    final context = _loadContext();
    final issues = <String>[];
    final features = <FeatureSummary>[];

    for (final manifest in context.manifests) {
      final computed = context.computed[manifest.id]!;
      final summary = FeatureSummary(
        id: manifest.id,
        title: manifest.title,
        seal: computed.aggregate,
        fileCount: computed.files.length,
        contractCount: computed.contracts.length,
      );
      features.add(summary);

      final sealPath = p.join(root, _sealsDir, '${manifest.id}.json');
      final sealFile = File(sealPath);
      if (!sealFile.existsSync()) {
        issues.add('${manifest.id}: missing seal file ${_rel(sealFile)}');
        continue;
      }

      final Object? stored;
      try {
        stored = jsonDecode(sealFile.readAsStringSync());
      } on FormatException catch (error) {
        issues.add('${manifest.id}: invalid seal JSON: ${error.message}');
        continue;
      }
      if (canonicalJson(_plain(stored)) != canonicalJson(computed.document)) {
        issues.add(
          '${manifest.id}: seal mismatch; run feature_seal reseal '
          '${manifest.id} --reason "..." after tests pass',
        );
      }
    }

    issues.addAll(context.unowned.map((file) => 'unowned managed file: $file'));

    final sealsDirectory = Directory(p.join(root, _sealsDir));
    if (sealsDirectory.existsSync()) {
      final known = context.manifests.map((m) => '${m.id}.json').toSet();
      for (final entity in sealsDirectory.listSync()) {
        if (entity is File && entity.path.endsWith('.json')) {
          final name = p.basename(entity.path);
          if (!known.contains(name)) {
            issues.add('orphan seal file: ${_rel(entity)}');
          }
        }
      }
    }

    return SealCheckResult(features: features, issues: issues);
  }

  void reseal(String featureId, String reason) {
    final cleanReason = reason.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (cleanReason.isEmpty) {
      throw const SealToolException('--reason is required for reseal.');
    }

    final context = _loadContext();
    if (context.unowned.isNotEmpty) {
      throw SealToolException(
        'Cannot reseal while managed files have no owner:\n'
        '${context.unowned.map((file) => '  - $file').join('\n')}',
      );
    }
    final computed = context.computed[featureId];
    if (computed == null) {
      throw SealToolException('Unknown feature: $featureId');
    }

    final sealFile = File(p.join(root, _sealsDir, '$featureId.json'));
    String? oldSeal;
    if (sealFile.existsSync()) {
      try {
        final decoded = _plain(jsonDecode(sealFile.readAsStringSync()));
        if (decoded is Map<String, Object?> && decoded['seal'] is String) {
          oldSeal = decoded['seal']! as String;
        }
      } on FormatException {
        oldSeal = null;
      }
    }

    _writeText(
      sealFile,
      '${const JsonEncoder.withIndent('  ').convert(computed.document)}\n',
    );

    if (oldSeal == computed.aggregate) {
      return;
    }

    final changelog = File(p.join(root, _changelogPath));
    final buffer = StringBuffer();
    if (!changelog.existsSync()) {
      buffer.writeln('# Feature seal changelog');
      buffer.writeln();
      buffer.writeln(
        'Append-only log of reseals. Every entry needs passing tests and a reason.',
      );
      buffer.writeln();
    } else {
      final existing = changelog.readAsStringSync();
      if (existing.isNotEmpty && !existing.endsWith('\n')) {
        buffer.writeln();
      }
    }
    buffer
      ..writeln('## $featureId — ${DateTime.now().toUtc().toIso8601String()}')
      ..writeln()
      ..writeln('- Old: ${oldSeal == null ? 'none' : '`$oldSeal`'}')
      ..writeln('- New: `${computed.aggregate}`')
      ..writeln('- Files: ${computed.files.length}')
      ..writeln('- Contracts: ${computed.contracts.length}')
      ..writeln('- Reason: $cleanReason')
      ..writeln();
    changelog.writeAsStringSync(buffer.toString(), mode: FileMode.append);
  }

  ImpactResult analyzeImpact({required String from, required String to}) {
    final context = _loadContext();
    final result = _runGit([
      'diff',
      '--name-only',
      '--diff-filter=ACMRT',
      from,
      to,
      '--',
    ]);
    if (result.exitCode != 0) {
      throw SealToolException(
        'git diff failed: ${(result.stderr as String).trim()}',
      );
    }

    final changedFiles = <String>[];
    for (final line in (result.stdout as String).split(RegExp(r'\r?\n'))) {
      final path = _normalizeRelative(line.trim());
      if (path.isNotEmpty) {
        changedFiles.add(path);
      }
    }
    changedFiles.sort();

    final affectedIds = <String>{};
    final unowned = <String>[];
    for (final file in changedFiles) {
      final owner = context.owners[file];
      if (owner != null) {
        affectedIds.add(owner);
      } else if (_isUnderManagedRoot(file, context.config)) {
        unowned.add(file);
      }
    }

    var changed = true;
    while (changed) {
      changed = false;
      for (final manifest in context.manifests) {
        if (affectedIds.contains(manifest.id)) {
          continue;
        }
        if (manifest.dependsOn.any(affectedIds.contains)) {
          affectedIds.add(manifest.id);
          changed = true;
        }
      }
    }

    final affected =
        context.manifests
            .where((manifest) => affectedIds.contains(manifest.id))
            .toList()
          ..sort((a, b) => a.id.compareTo(b.id));

    return ImpactResult(
      changedFiles: changedFiles,
      affected: affected,
      unownedChangedFiles: unowned..sort(),
    );
  }

  String sealSession(String filePath, {bool replace = false}) {
    final target = _resolveSessionFile(filePath);
    final relative = _rel(target);
    final digest = _hashFile(target);

    final manifest = File(p.join(root, _sessionHashesPath));
    final hashes = <String, String>{};
    if (manifest.existsSync()) {
      for (final rawLine in manifest.readAsLinesSync()) {
        final line = rawLine.trim();
        if (line.isEmpty || line.startsWith('#')) {
          continue;
        }
        final match = _sessionLine.firstMatch(line);
        if (match == null) {
          throw SealToolException(
            'Invalid line in ${_rel(manifest)}: $rawLine',
          );
        }
        hashes[match.group(2)!] = match.group(1)!;
      }
    }

    final existing = hashes[relative];
    if (existing != null && existing != digest && !replace) {
      throw SealToolException(
        'Session file already has a different recorded hash: $relative\n'
        'Session records are append-only. Add a correction addendum and rerun '
        'with --replace only for an intentional correction.',
      );
    }
    if (existing == digest) {
      return digest;
    }

    hashes[relative] = digest;
    final buffer = StringBuffer()
      ..writeln('# SHA-256 of closed session files.')
      ..writeln(
        '# Append-only records. Update only with an explicit addendum.',
      );
    final keys = hashes.keys.toList()..sort();
    for (final key in keys) {
      buffer.writeln('${hashes[key]}  $key');
    }
    _writeText(manifest, buffer.toString());
    return digest;
  }

  File _resolveSessionFile(String filePath) {
    final fromCwd = File(p.normalize(p.absolute(filePath)));
    final fromRoot = File(p.normalize(p.join(root, filePath)));
    final candidate = fromCwd.existsSync()
        ? fromCwd
        : fromRoot.existsSync()
        ? fromRoot
        : null;
    if (candidate == null) {
      throw SealToolException('Session file not found: $filePath');
    }

    final relative = _rel(candidate);
    if (!relative.startsWith('docs/agent/sessions/') ||
        !relative.endsWith('.md') ||
        relative.endsWith('/_TEMPLATE.md')) {
      throw SealToolException(
        'Only a session file under docs/agent/sessions/ may be sealed: $relative',
      );
    }
    return candidate;
  }

  _Context _loadContext() {
    final configFile = File(p.join(root, _configPath));
    if (!configFile.existsSync()) {
      throw SealToolException('Missing seal config: $_configPath');
    }
    final configMap = _asMap(_parseYaml(configFile), _configPath);
    final managedRoots = _stringList(
      configMap['managed_roots'],
      'managed_roots',
    );
    if (managedRoots.isEmpty) {
      throw const SealToolException('seal-config.yaml needs managed_roots.');
    }

    final manifests = _loadManifests();
    _validateDependencies(manifests);
    final repoFiles = _repoFiles();
    final owners = <String, String>{};
    final computed = <String, _ComputedFeature>{};

    for (final manifest in manifests) {
      final files = _expandOwns(manifest, repoFiles);
      for (final file in files.keys) {
        final previous = owners[file];
        if (previous != null) {
          throw SealToolException(
            'File owned by both $previous and ${manifest.id}: $file',
          );
        }
        owners[file] = manifest.id;
      }
      final feature = _computeFeature(manifest, files);
      computed[manifest.id] = feature;
    }

    final unowned = <String>[];
    for (final managedRoot in managedRoots) {
      final normalizedRoot = _normalizeRelative(managedRoot);
      final rootDirectory = Directory(p.join(root, normalizedRoot));
      if (!rootDirectory.existsSync()) {
        throw SealToolException('Managed root does not exist: $normalizedRoot');
      }
      for (final file in repoFiles) {
        if ((file == normalizedRoot || file.startsWith('$normalizedRoot/')) &&
            !owners.containsKey(file)) {
          unowned.add(file);
        }
      }
    }
    unowned.sort();

    return _Context(
      config: configFile.readAsStringSync(),
      manifests: manifests,
      repoFiles: repoFiles,
      owners: owners,
      computed: computed,
      unowned: unowned,
    );
  }

  List<FeatureManifest> _loadManifests() {
    final directory = Directory(p.join(root, _featuresDir));
    if (!directory.existsSync()) {
      throw const SealToolException('Missing feature manifest directory.');
    }
    final files =
        directory
            .listSync()
            .whereType<File>()
            .where(
              (file) =>
                  file.path.endsWith('.yaml') || file.path.endsWith('.yml'),
            )
            .toList()
          ..sort((a, b) => a.path.compareTo(b.path));
    if (files.isEmpty) {
      throw const SealToolException('No feature manifests exist.');
    }

    final manifests = <FeatureManifest>[];
    final ids = <String>{};
    for (final file in files) {
      final relative = _rel(file);
      final map = _asMap(_parseYaml(file), relative);
      final id = _requiredString(map, 'id', relative);
      if (!_manifestId.hasMatch(id)) {
        throw SealToolException('Invalid feature id "$id" in $relative');
      }
      if (!ids.add(id)) {
        throw SealToolException('Duplicate feature id "$id"');
      }
      final title = _requiredString(map, 'title', relative);
      final owns = _stringList(map['owns'], '$relative owns');
      if (owns.isEmpty) {
        throw SealToolException('$relative needs at least one owns entry.');
      }
      final contracts = <ContractSpec>[];
      final rawContracts = map['contracts'];
      if (rawContracts != null) {
        if (rawContracts is! List<Object?>) {
          throw SealToolException('$relative contracts must be a list.');
        }
        for (final raw in rawContracts) {
          final contract = _asMap(raw, '$relative contract');
          final contractFile = _normalizeRelative(
            _requiredString(contract, 'file', relative),
          );
          final whole = contract['whole'] == true;
          final operations = _stringList(
            contract['operations'],
            '$relative contract operations',
          );
          if (whole && operations.isNotEmpty) {
            throw SealToolException(
              '$relative contract cannot set both whole and operations.',
            );
          }
          if (!whole && operations.isEmpty) {
            throw SealToolException(
              '$relative contract needs operations or whole: true.',
            );
          }
          contracts.add(
            ContractSpec(
              file: contractFile,
              whole: whole,
              operations: operations,
            ),
          );
        }
      }
      manifests.add(
        FeatureManifest(
          id: id,
          title: title,
          owns: owns.map(_normalizeRelative).toList(),
          contracts: contracts,
          dependsOn: _stringList(map['depends_on'], '$relative depends_on'),
          tests: _stringList(map['tests'], '$relative tests'),
        ),
      );
    }
    manifests.sort((a, b) => a.id.compareTo(b.id));
    return manifests;
  }

  void _validateDependencies(List<FeatureManifest> manifests) {
    final ids = manifests.map((manifest) => manifest.id).toSet();
    final graph = <String, List<String>>{};
    for (final manifest in manifests) {
      for (final dependency in manifest.dependsOn) {
        if (!ids.contains(dependency)) {
          throw SealToolException(
            '${manifest.id} depends on unknown feature $dependency',
          );
        }
        if (dependency == manifest.id) {
          throw SealToolException('${manifest.id} depends on itself');
        }
      }
      graph[manifest.id] = manifest.dependsOn;
    }

    final visiting = <String>{};
    final visited = <String>{};
    void visit(String id) {
      if (visited.contains(id)) {
        return;
      }
      if (!visiting.add(id)) {
        throw SealToolException('Feature dependency cycle includes $id');
      }
      for (final dependency in graph[id] ?? const <String>[]) {
        visit(dependency);
      }
      visiting.remove(id);
      visited.add(id);
    }

    for (final id in ids) {
      visit(id);
    }
  }

  SplayTreeMap<String, String> _expandOwns(
    FeatureManifest manifest,
    List<String> repoFiles,
  ) {
    final files = SplayTreeMap<String, String>();
    for (final owned in manifest.owns) {
      final fileSystemPath = p.join(root, owned);
      final entityType = FileSystemEntity.typeSync(fileSystemPath);
      if (entityType == FileSystemEntityType.file) {
        files[owned] = _hashFile(File(fileSystemPath));
      } else if (entityType == FileSystemEntityType.directory) {
        var matched = 0;
        for (final candidate in repoFiles) {
          if (candidate.startsWith('$owned/')) {
            files[candidate] = _hashFile(File(p.join(root, candidate)));
            matched++;
          }
        }
        if (matched == 0) {
          throw SealToolException(
            '${manifest.id} owns an empty or fully ignored directory: $owned',
          );
        }
      } else {
        throw SealToolException('${manifest.id} owns a missing path: $owned');
      }
    }
    return files;
  }

  _ComputedFeature _computeFeature(
    FeatureManifest manifest,
    SplayTreeMap<String, String> files,
  ) {
    final contractOutputs = <Map<String, Object?>>[];
    final contracts = [...manifest.contracts]
      ..sort((a, b) => a.file.compareTo(b.file));
    final loadedDocuments = <String, Object?>{};

    for (final contract in contracts) {
      final document = loadedDocuments.putIfAbsent(
        contract.file,
        () => _loadYamlRelative(contract.file),
      );
      final operations = SplayTreeMap<String, String>();
      String fingerprint;
      if (contract.whole) {
        _validateContractRefs(document, contract.file);
        fingerprint = _digest(canonicalJson(document));
      } else {
        for (final rawOperation in contract.operations) {
          final operation = _normalizeOperation(rawOperation);
          operations[operation] = _operationFingerprint(document, operation);
        }
        fingerprint = _digest(canonicalJson(operations));
      }
      contractOutputs.add(<String, Object?>{
        'file': contract.file,
        'scope': contract.whole ? 'whole' : 'operations',
        'operations': Map<String, String>.from(operations),
        'fingerprint': fingerprint,
      });
    }
    contractOutputs.sort(
      (a, b) => (a['file']! as String).compareTo(b['file']! as String),
    );

    final dependsOn = [...manifest.dependsOn]..sort();
    final payload = <String, Object?>{
      'schema': _schemaVersion,
      'feature': manifest.id,
      'title': manifest.title,
      'files': Map<String, String>.from(files),
      'contracts': contractOutputs,
      'depends_on': dependsOn,
    };
    final aggregate = _digest(canonicalJson(payload));
    final document = <String, Object?>{
      'schema': _schemaVersion,
      'feature': manifest.id,
      'title': manifest.title,
      'seal': aggregate,
      'files': Map<String, String>.from(files),
      'contracts': contractOutputs,
      'depends_on': dependsOn,
    };
    return _ComputedFeature(
      manifest: manifest,
      files: files,
      contracts: contractOutputs,
      aggregate: aggregate,
      document: document,
    );
  }

  void _validateContractRefs(Object? document, String file) {
    void visit(Object? node) {
      if (node is Map<String, Object?>) {
        final ref = node[r'$ref'];
        if (ref is String) {
          if (!ref.startsWith('#/')) {
            throw SealToolException(
              'External contract reference is not allowed in $file: $ref',
            );
          }
          _resolveJsonPointer(document, ref);
        }
        for (final value in node.values) {
          visit(value);
        }
      } else if (node is List<Object?>) {
        for (final value in node) {
          visit(value);
        }
      }
    }

    visit(document);
  }

  String _operationFingerprint(Object? document, String operation) {
    final parts = operation.split(' ');
    if (parts.length != 2 || parts[1].isEmpty) {
      throw SealToolException('Invalid contract operation: $operation');
    }
    final method = parts[0].toLowerCase();
    final path = parts[1];
    final root = _plain(document);
    if (root is! Map<String, Object?>) {
      throw const SealToolException('OpenAPI document must be a mapping.');
    }
    final paths = root['paths'];
    if (paths is! Map<String, Object?>) {
      throw const SealToolException('OpenAPI document has no paths mapping.');
    }
    final pathItem = paths[path];
    if (pathItem is! Map<String, Object?>) {
      throw SealToolException(
        'Contract operation path does not exist: $operation',
      );
    }
    final operationNode = pathItem[method];
    if (operationNode == null) {
      throw SealToolException('Contract operation does not exist: $operation');
    }

    final referenced = SplayTreeMap<String, Object?>();
    final resolved = <String>{};
    void visit(Object? node) {
      if (node is Map<String, Object?>) {
        final ref = node[r'$ref'];
        if (ref is String && ref.startsWith('#/')) {
          if (!resolved.add(ref)) {
            return;
          }
          final target = _resolveJsonPointer(root, ref);
          referenced[ref] = target;
          visit(target);
        }
        for (final value in node.values) {
          visit(value);
        }
      } else if (node is List<Object?>) {
        for (final value in node) {
          visit(value);
        }
      }
    }

    visit(operationNode);
    return _digest(
      canonicalJson(<String, Object?>{
        'operation': operationNode,
        'referenced': referenced,
      }),
    );
  }

  Object? _resolveJsonPointer(Object? document, String ref) {
    var current = document;
    for (final rawPart in ref.substring(2).split('/')) {
      final part = rawPart.replaceAll('~1', '/').replaceAll('~0', '~');
      if (current is Map<String, Object?> && current.containsKey(part)) {
        current = current[part];
      } else if (current is List<Object?>) {
        final index = int.tryParse(part);
        if (index == null || index < 0 || index >= current.length) {
          throw SealToolException('Unresolvable contract reference: $ref');
        }
        current = current[index];
      } else {
        throw SealToolException('Unresolvable contract reference: $ref');
      }
    }
    return current;
  }

  String _normalizeOperation(String raw) {
    final parts = raw.trim().split(RegExp(r'\s+'));
    if (parts.length < 2) {
      throw SealToolException('Invalid contract operation: $raw');
    }
    final method = parts.first.toUpperCase();
    if (!const {
      'GET',
      'POST',
      'PUT',
      'PATCH',
      'DELETE',
      'HEAD',
      'OPTIONS',
    }.contains(method)) {
      throw SealToolException('Invalid contract method: $raw');
    }
    final path = parts.sublist(1).join(' ');
    if (!path.startsWith('/')) {
      throw SealToolException(
        'Contract operation path must start with /: $raw',
      );
    }
    return '$method $path';
  }

  List<String> _repoFiles() {
    final result = _tryRunGit(const [
      'ls-files',
      '-z',
      '--cached',
      '--others',
      '--exclude-standard',
    ]);
    if (result != null && result.exitCode == 0) {
      final files = <String>[];
      for (final raw in (result.stdout as String).split('\u0000')) {
        final path = _normalizeRelative(raw);
        if (path.isNotEmpty && File(p.join(root, path)).existsSync()) {
          files.add(path);
        }
      }
      files.sort();
      return files;
    }

    final rootDirectory = Directory(root);
    final files =
        rootDirectory
            .listSync(recursive: true, followLinks: false)
            .whereType<File>()
            .map((file) => _rel(file))
            .where((path) => !_hasExcludedSegment(path))
            .toList()
          ..sort();
    return files;
  }

  ProcessResult? _tryRunGit(List<String> arguments) {
    try {
      return _runGit(arguments);
    } on SealToolException {
      return null;
    }
  }

  ProcessResult _runGit(List<String> arguments) {
    try {
      return Process.runSync(
        'git',
        arguments,
        workingDirectory: root,
        stdoutEncoding: utf8,
        stderrEncoding: utf8,
      );
    } on ProcessException catch (error) {
      throw SealToolException('Could not run git: ${error.message}');
    }
  }

  Object? _parseYaml(File file) {
    try {
      return _plain(loadYaml(file.readAsStringSync()));
    } on YamlException catch (error) {
      throw SealToolException('Invalid YAML in ${_rel(file)}: $error');
    } on FileSystemException catch (error) {
      throw SealToolException('Could not read ${_rel(file)}: ${error.message}');
    }
  }

  Object? _loadYamlRelative(String relative) {
    final file = File(p.join(root, relative));
    if (!file.existsSync()) {
      throw SealToolException('Contract file does not exist: $relative');
    }
    return _parseYaml(file);
  }

  Map<String, Object?> _asMap(Object? value, String context) {
    if (value is Map<String, Object?>) {
      return value;
    }
    if (value is Map<Object?, Object?>) {
      return <String, Object?>{
        for (final entry in value.entries)
          if (entry.key is String) entry.key! as String: entry.value,
      };
    }
    throw SealToolException('$context must be a mapping.');
  }

  String _requiredString(Map<String, Object?> map, String key, String context) {
    final value = map[key];
    if (value is String && value.trim().isNotEmpty) {
      return value.trim();
    }
    throw SealToolException('$context requires a non-empty string "$key".');
  }

  List<String> _stringList(Object? value, String context) {
    if (value == null) {
      return <String>[];
    }
    if (value is! List<Object?>) {
      throw SealToolException('$context must be a list.');
    }
    final result = <String>[];
    for (final item in value) {
      if (item is! String || item.trim().isEmpty) {
        throw SealToolException('$context entries must be non-empty strings.');
      }
      result.add(item.trim());
    }
    return result;
  }

  Object? _plain(Object? value) {
    if (value is Map<Object?, Object?>) {
      return <String, Object?>{
        for (final entry in value.entries)
          if (entry.key is String) entry.key! as String: _plain(entry.value),
      };
    }
    if (value is List<Object?>) {
      return value.map(_plain).toList();
    }
    if (value is DateTime) {
      return value.toUtc().toIso8601String();
    }
    return value;
  }

  String _hashFile(File file) => _digestBytes(file.readAsBytesSync());
  String _digestBytes(List<int> bytes) {
    final typed = bytes is Uint8List ? bytes : Uint8List.fromList(bytes);
    return sha256.convert(normalizeLineEndings(typed)).toString();
  }

  String _digest(String text) => sha256.convert(utf8.encode(text)).toString();

  bool _hasExcludedSegment(String path) =>
      path.split('/').any(_excludedDirectories.contains);

  bool _isUnderManagedRoot(String file, String config) {
    final configDocument = _plain(_parseYaml(File(p.join(root, _configPath))));
    if (configDocument is! Map<String, Object?>) {
      return false;
    }
    for (final rootEntry in _stringList(
      configDocument['managed_roots'],
      'managed_roots',
    )) {
      final managedRoot = _normalizeRelative(rootEntry);
      if (file == managedRoot || file.startsWith('$managedRoot/')) {
        return true;
      }
    }
    return false;
  }

  String _normalizeRelative(String value) {
    var normalized = value.replaceAll(r'\', '/').trim();
    while (normalized.startsWith('./')) {
      normalized = normalized.substring(2);
    }
    while (normalized.endsWith('/')) {
      normalized = normalized.substring(0, normalized.length - 1);
    }
    return normalized;
  }

  String _rel(File file) => p
      .relative(p.normalize(p.absolute(file.path)), from: root)
      .replaceAll(r'\', '/');

  void _writeText(File file, String content) {
    file.parent.createSync(recursive: true);
    file.writeAsStringSync(content);
  }
}

/// Canonical JSON with sorted object keys, used for every aggregate hash.
String canonicalJson(Object? value) {
  final buffer = StringBuffer();
  void write(Object? node) {
    if (node == null) {
      buffer.write('null');
    } else if (node is String) {
      buffer.write(jsonEncode(node));
    } else if (node is bool || node is num) {
      buffer.write(jsonEncode(node));
    } else if (node is DateTime) {
      buffer.write(jsonEncode(node.toUtc().toIso8601String()));
    } else if (node is List<Object?>) {
      buffer.write('[');
      for (var index = 0; index < node.length; index++) {
        if (index > 0) {
          buffer.write(',');
        }
        write(node[index]);
      }
      buffer.write(']');
    } else if (node is Map<Object?, Object?>) {
      final entries = <MapEntry<String, Object?>>[];
      for (final entry in node.entries) {
        if (entry.key is! String) {
          throw SealToolException('Canonical JSON requires string keys.');
        }
        entries.add(MapEntry(entry.key! as String, entry.value));
      }
      entries.sort((a, b) => a.key.compareTo(b.key));
      buffer.write('{');
      for (var index = 0; index < entries.length; index++) {
        if (index > 0) {
          buffer.write(',');
        }
        buffer.write(jsonEncode(entries[index].key));
        buffer.write(':');
        write(entries[index].value);
      }
      buffer.write('}');
    } else {
      throw SealToolException('Unsupported value in canonical JSON: $node');
    }
  }

  write(value);
  return buffer.toString();
}

/// Normalises textual line endings to LF; binary content is left unchanged.
List<int> normalizeLineEndings(Uint8List bytes) {
  if (bytes.contains(0)) {
    return bytes;
  }
  final output = BytesBuilder(copy: false);
  for (var index = 0; index < bytes.length; index++) {
    final byte = bytes[index];
    if (byte == 13) {
      output.addByte(10);
      if (index + 1 < bytes.length && bytes[index + 1] == 10) {
        index++;
      }
    } else {
      output.addByte(byte);
    }
  }
  return output.takeBytes();
}
