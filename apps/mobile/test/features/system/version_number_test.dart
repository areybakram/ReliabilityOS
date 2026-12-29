import 'package:flutter_test/flutter_test.dart';
import 'package:reliabilityos_mobile/features/system/domain/version_number.dart';

void main() {
  group('VersionNumber', () {
    test('parses semantic versions and ignores build metadata', () {
      final version = VersionNumber.parse('1.4.2+45');

      expect(version.major, 1);
      expect(version.minor, 4);
      expect(version.patch, 2);
      expect(version.preRelease, isNull);
    });

    test('parses pre-release labels', () {
      final version = VersionNumber.parse('1.4.2-beta.1');

      expect(version.preRelease, 'beta.1');
      expect(version.toString(), '1.4.2-beta.1');
    });

    test('rejects malformed versions', () {
      expect(() => VersionNumber.parse('1.4'), throwsFormatException);
      expect(() => VersionNumber.parse('v1.4.2'), throwsFormatException);
      expect(() => VersionNumber.parse('1.4.x'), throwsFormatException);
    });

    test('orders major, minor, patch and pre-release correctly', () {
      expect(
        VersionNumber.parse('1.0.0').compareTo(VersionNumber.parse('2.0.0')),
        lessThan(0),
      );
      expect(
        VersionNumber.parse('1.2.0').compareTo(VersionNumber.parse('1.10.0')),
        lessThan(0),
      );
      expect(
        VersionNumber.parse('1.2.3').compareTo(VersionNumber.parse('1.2.3')),
        0,
      );
      expect(
        VersionNumber.parse('1.2.3')
            .compareTo(VersionNumber.parse('1.2.3-rc.1')),
        greaterThan(0),
      );
    });
  });
}
