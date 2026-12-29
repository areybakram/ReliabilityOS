enum AppEnvironment {
  dev('dev'),
  staging('staging'),
  prod('prod');

  const AppEnvironment(this.label);

  final String label;

  bool get isProduction => this == AppEnvironment.prod;
  bool get isDevelopment => this == AppEnvironment.dev;
}
