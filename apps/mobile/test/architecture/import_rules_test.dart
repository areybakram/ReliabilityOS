import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

final _importPattern = RegExp(
  r'''^\s*(?:import|export|part)\s+['"]([^'"]+)['"]''',
  multiLine: true,
);

void main() {
  final files = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .where((file) => file.path.endsWith('.dart'))
      .toList(growable: false);

  group('architecture import rules', () {
    test('feature files stay inside a known layer', () {
      final violations = <String>[];

      for (final file in files) {
        final relative = _relative(file);
        final location = _localLayer(relative);
        if (location == null) {
          continue;
        }
        if (location.layer == null || !_knownLayers.contains(location.layer)) {
          violations.add('$relative: unknown feature layer');
        }
      }

      expect(violations, isEmpty, reason: violations.join('\n'));
    });

    test('domain is pure Dart', () {
      _expectNoForbiddenTransitions(
        sourceLayer: 'domain',
        forbiddenTargetLayers: const {'application', 'data', 'presentation'},
        forbiddenExternalPrefixes: _uiAndInfrastructurePackages,
      );
    });

    test('application does not import data or presentation', () {
      _expectNoForbiddenTransitions(
        sourceLayer: 'application',
        forbiddenTargetLayers: const {'data', 'presentation'},
      );
    });

    test('data does not import presentation', () {
      _expectNoForbiddenTransitions(
        sourceLayer: 'data',
        forbiddenTargetLayers: const {'presentation'},
      );
    });

    test('presentation does not call infrastructure directly', () {
      _expectNoForbiddenTransitions(
        sourceLayer: 'presentation',
        forbiddenTargetLayers: const {'data'},
        forbiddenExternalPrefixes: _infrastructurePackages,
      );
    });

    test('a feature does not import another feature data or presentation', () {
      final violations = <String>[];

      for (final file in files) {
        final relative = _relative(file);
        final source = _localLayer(relative);
        if (source?.layer == null) {
          continue;
        }

        for (final import in _importsOf(file)) {
          final target = import.resolved == null
              ? null
              : _localLayer(import.resolved!);
          if (target?.layer == null || target!.feature == source!.feature) {
            continue;
          }
          if (target.layer == 'data' || target.layer == 'presentation') {
            violations.add(
              '$relative imports ${target.feature}/${target.layer} '
              'via ${import.raw}',
            );
          }
        }
      }

      expect(violations, isEmpty, reason: violations.join('\n'));
    });
  });
}

const _knownLayers = {'domain', 'application', 'data', 'presentation'};

const _uiAndInfrastructurePackages = <String>[
  'package:flutter/',
  'package:material_ui/',
  'package:flutter_riverpod/',
  'package:riverpod/',
  'package:dio/',
  'package:drift/',
  'package:flutter_secure_storage/',
  'package:firebase_',
  'package:sentry',
  'package:go_router/',
];

const _infrastructurePackages = <String>[
  'package:dio/',
  'package:drift/',
  'package:flutter_secure_storage/',
  'package:firebase_',
  'package:sentry',
];

typedef _Location = ({String? feature, String? layer});

typedef _Import = ({String raw, String? resolved});

String _relative(File file) => file.path.replaceAll(r'\', '/');

_Location? _localLayer(String libRelativePath) {
  final segments = libRelativePath.split('/');
  final featureIndex = segments.indexOf('features');
  if (featureIndex == -1) {
    return null;
  }
  if (segments.length <= featureIndex + 2) {
    return (feature: segments[featureIndex + 1], layer: null);
  }
  return (
    feature: segments[featureIndex + 1],
    layer: segments[featureIndex + 2],
  );
}

List<_Import> _importsOf(File file) {
  final relative = _relative(file);
  final source = file.readAsStringSync();
  final imports = <_Import>[];
  for (final match in _importPattern.allMatches(source)) {
    final raw = match.group(1);
    if (raw == null) {
      continue;
    }
    imports.add((raw: raw, resolved: _resolveImport(raw, relative)));
  }
  return imports;
}

String? _resolveImport(String uri, String sourcePath) {
  if (uri.startsWith('dart:')) {
    return null;
  }
  if (uri.startsWith('package:reliabilityos_mobile/')) {
    return _normalize(
      uri.substring('package:reliabilityos_mobile/'.length).split('/'),
    );
  }
  if (uri.startsWith('package:')) {
    return null;
  }

  final sourceDirectory = sourcePath.split('/')..removeLast();
  return _normalize([...sourceDirectory, ...uri.split('/')]);
}

String _normalize(List<String> segments) {
  final result = <String>[];
  for (final segment in segments) {
    if (segment == '..') {
      if (result.isNotEmpty) {
        result.removeLast();
      }
    } else if (segment != '.' && segment.isNotEmpty) {
      result.add(segment);
    }
  }
  return result.join('/');
}

void _expectNoForbiddenTransitions({
  required String sourceLayer,
  required Set<String> forbiddenTargetLayers,
  List<String> forbiddenExternalPrefixes = const [],
}) {
  final violations = <String>[];
  final files = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .where((file) => file.path.endsWith('.dart'));

  for (final file in files) {
    final relative = _relative(file);
    final source = _localLayer(relative);
    if (source?.layer != sourceLayer) {
      continue;
    }

    for (final import in _importsOf(file)) {
      final externalViolation = forbiddenExternalPrefixes.any(
        import.raw.startsWith,
      );
      final resolved = import.resolved;
      final target = resolved == null ? null : _localLayer(resolved);
      final localViolation =
          target?.layer != null &&
          forbiddenTargetLayers.contains(target!.layer);

      if (externalViolation || localViolation) {
        violations.add('$relative imports ${import.raw}');
      }
    }
  }

  expect(violations, isEmpty, reason: violations.join('\n'));
}
