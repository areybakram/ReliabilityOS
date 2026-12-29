import 'package:flutter/widgets.dart';

import '../core/config/app_config.dart';
import '../core/config/app_environment.dart';
import 'app.dart';

/// Shared startup path for every environment entrypoint.
///
/// Product bootstrap work (storage, session restore, push handlers, error
/// reporting and routing) is added in later phases. Keeping one entrypoint
/// prevents flavours from drifting apart.
Future<void> bootstrap(AppEnvironment environment) async {
  WidgetsFlutterBinding.ensureInitialized();
  final config = AppConfig.fromEnvironment(environment);
  runApp(ReliabilityOsApp(config: config));
}
