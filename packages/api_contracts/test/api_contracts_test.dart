import 'dart:io';

import 'package:api_contracts/api_contracts.dart';
import 'package:test/test.dart';

void main() {
  test('exposes the draft contract identity', () {
    expect(apiContractVersion, 'v1');
    expect(apiContractDraftRevision, '0.1.0-draft');
  });

  test('official contract contains only implemented operations', () {
    final contract = File('openapi.yaml').readAsStringSync();

    expect(contract, contains('operationId: getAppVersionPolicy'));
    expect(contract, isNot(contains('/v1/auth/login')));
  });
}
