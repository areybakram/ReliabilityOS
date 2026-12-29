import 'app_environment.dart';

/// Validated runtime configuration for one app environment.
///
/// Build-time values come from `--dart-define` or `--dart-define-from-file`.
/// Staging and production reject missing, non-HTTPS or malformed base URLs so
/// that a misconfigured release fails before any screen is shown.
final class AppConfig {
  AppConfig._({
    required this.environment,
    required this.apiBaseUrl,
    required this.webBaseUrl,
  });

  factory AppConfig.fromEnvironment(AppEnvironment environment) {
    const apiOverride = String.fromEnvironment('API_BASE_URL');
    const webOverride = String.fromEnvironment('WEB_BASE_URL');

    final defaults = switch (environment) {
      AppEnvironment.dev => (
        api: 'http://10.0.2.2:3000',
        web: 'http://localhost:3000',
      ),
      AppEnvironment.staging => (api: '', web: ''),
      AppEnvironment.prod => (api: '', web: ''),
    };

    final api = _parseBaseUrl(
      name: 'API_BASE_URL',
      raw: apiOverride.isEmpty ? defaults.api : apiOverride,
      environment: environment,
    );
    final web = _parseBaseUrl(
      name: 'WEB_BASE_URL',
      raw: webOverride.isEmpty ? defaults.web : webOverride,
      environment: environment,
    );

    return AppConfig._(
      environment: environment,
      apiBaseUrl: api,
      webBaseUrl: web,
    );
  }

  final AppEnvironment environment;
  final String apiBaseUrl;
  final String webBaseUrl;

  static String _parseBaseUrl({
    required String name,
    required String raw,
    required AppEnvironment environment,
  }) {
    final value = raw.trim();
    if (value.isEmpty) {
      throw StateError('$name is required for ${environment.label}.');
    }

    final uri = Uri.tryParse(value);
    final hasValidScheme =
        uri != null &&
        (uri.scheme == 'https' ||
            (environment.isDevelopment && uri.scheme == 'http'));
    if (!hasValidScheme || uri.host.isEmpty) {
      throw StateError(
        '$name must be an absolute ${environment.isDevelopment ? 'HTTP(S)' : 'HTTPS'} URL.',
      );
    }
    if (uri.hasQuery || uri.hasFragment) {
      throw StateError('$name must not contain a query or fragment.');
    }

    return value.endsWith('/') ? value.substring(0, value.length - 1) : value;
  }
}
