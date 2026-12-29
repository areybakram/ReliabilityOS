import 'package:flutter_test/flutter_test.dart';
import 'package:reliabilityos_mobile/core/config/app_config.dart';
import 'package:reliabilityos_mobile/core/config/app_environment.dart';

void main() {
  group('AppConfig', () {
    test('development defaults use emulator and localhost URLs', () {
      final config = AppConfig.fromEnvironment(AppEnvironment.dev);

      expect(config.environment, AppEnvironment.dev);
      expect(config.apiBaseUrl, 'http://10.0.2.2:3000');
      expect(config.webBaseUrl, 'http://localhost:3000');
    });

    test('staging requires explicit base URLs', () {
      expect(
        () => AppConfig.fromEnvironment(AppEnvironment.staging),
        throwsA(isA<StateError>()),
      );
    });

    test('production requires explicit base URLs', () {
      expect(
        () => AppConfig.fromEnvironment(AppEnvironment.prod),
        throwsA(isA<StateError>()),
      );
    });
  });

  group('AppEnvironment', () {
    test('identifies development and production correctly', () {
      expect(AppEnvironment.dev.isDevelopment, isTrue);
      expect(AppEnvironment.dev.isProduction, isFalse);
      expect(AppEnvironment.prod.isProduction, isTrue);
      expect(AppEnvironment.staging.isProduction, isFalse);
    });
  });
}
