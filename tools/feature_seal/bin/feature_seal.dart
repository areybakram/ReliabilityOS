import 'dart:io';

import 'package:args/args.dart';
import 'package:feature_seal/feature_seal.dart';
import 'package:path/path.dart' as p;

void main(List<String> arguments) {
  final parser = ArgParser()
    ..addCommand(
      'check',
      ArgParser()..addOption('root', help: 'Repository root. Optional.'),
    )
    ..addCommand(
      'impact',
      ArgParser()
        ..addOption('root', help: 'Repository root. Optional.')
        ..addOption('from', mandatory: true, help: 'Base git revision.')
        ..addOption('to', mandatory: true, help: 'Head git revision.'),
    )
    ..addCommand(
      'reseal',
      ArgParser()
        ..addOption('root', help: 'Repository root. Optional.')
        ..addOption(
          'reason',
          mandatory: true,
          help: 'Why this feature changed.',
        ),
    )
    ..addCommand(
      'seal-session',
      ArgParser()
        ..addOption('root', help: 'Repository root. Optional.')
        ..addFlag(
          'replace',
          negatable: false,
          help: 'Allow replacing a recorded addendum hash.',
        ),
    );

  final ArgResults top;
  try {
    top = parser.parse(arguments);
  } on FormatException catch (error) {
    stderr.writeln(error.message);
    stderr.writeln(_usage(parser));
    exitCode = 64;
    return;
  }

  final command = top.command;
  if (command == null) {
    stdout.writeln(_usage(parser));
    exitCode = 64;
    return;
  }

  try {
    final root = _resolveRoot(command.option('root'));
    final engine = SealEngine(root);

    switch (command.name) {
      case 'check':
        final result = engine.check();
        for (final feature in result.features) {
          stdout.writeln(
            'SEALED ${feature.id} ${feature.seal} '
            '(${feature.fileCount} files, ${feature.contractCount} contracts)',
          );
        }
        for (final issue in result.issues) {
          stderr.writeln('ERROR $issue');
        }
        if (!result.ok) {
          exitCode = 1;
        } else {
          stdout.writeln(
            'OK ${result.features.length} features sealed; no drift detected.',
          );
        }
        return;

      case 'impact':
        final result = engine.analyzeImpact(
          from: command.option('from')!,
          to: command.option('to')!,
        );
        stdout.writeln('Changed files: ${result.changedFiles.length}');
        if (result.unownedChangedFiles.isNotEmpty) {
          stdout.writeln('Unowned managed files changed:');
          for (final file in result.unownedChangedFiles) {
            stdout.writeln('  - $file');
          }
        }
        if (result.affected.isEmpty) {
          stdout.writeln('No sealed features are affected.');
        } else {
          stdout.writeln('Affected features:');
          for (final feature in result.affected) {
            stdout.writeln('  - ${feature.id}: ${feature.title}');
            for (final test in feature.tests) {
              stdout.writeln('      test: $test');
            }
          }
        }
        return;

      case 'reseal':
        final featureId = command.rest.isEmpty ? null : command.rest.first;
        if (featureId == null) {
          throw const SealToolException('reseal needs a feature id.');
        }
        engine.reseal(featureId, command.option('reason')!);
        stdout.writeln('OK resealed $featureId');
        return;

      case 'seal-session':
        if (command.rest.isEmpty) {
          throw const SealToolException('seal-session needs a file path.');
        }
        final digest = engine.sealSession(
          command.rest.first,
          replace: command.flag('replace'),
        );
        stdout.writeln('OK session SHA-256 $digest');
        return;

      default:
        throw SealToolException('Unknown command: ${command.name}');
    }
  } on SealToolException catch (error) {
    stderr.writeln('ERROR ${error.message}');
    exitCode = 1;
  } on FileSystemException catch (error) {
    stderr.writeln('ERROR ${error.message}: ${error.path ?? ''}');
    exitCode = 1;
  }
}

String _resolveRoot(String? provided) {
  if (provided != null) {
    final directory = Directory(p.normalize(p.absolute(provided)));
    if (!File(p.join(directory.path, 'docs', 'agent', 'seal-config.yaml'))
        .existsSync()) {
      throw SealToolException(
        'Not a ReliabilityOS repository root: ${directory.path}',
      );
    }
    return directory.path;
  }

  var current = Directory.current.absolute;
  while (true) {
    if (File(p.join(current.path, 'docs', 'agent', 'seal-config.yaml'))
        .existsSync()) {
      return current.path;
    }
    final parent = current.parent;
    if (parent.path == current.path) {
      throw const SealToolException(
        'Could not find repository root. Run inside the repository or pass --root.',
      );
    }
    current = parent;
  }
}

String _usage(ArgParser parser) {
  return 'Usage: dart run bin/feature_seal.dart <command> [options]\n\n'
      '${parser.usage}';
}
