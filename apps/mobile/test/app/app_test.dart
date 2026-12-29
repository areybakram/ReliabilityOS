import 'package:flutter_test/flutter_test.dart';
import 'package:reliabilityos_mobile/app/app.dart';
import 'package:reliabilityos_mobile/core/config/app_config.dart';
import 'package:reliabilityos_mobile/core/config/app_environment.dart';

void main() {
  testWidgets('boots to the localized Phase 0 placeholder', (
    WidgetTester tester,
  ) async {
    final config = AppConfig.fromEnvironment(AppEnvironment.dev);

    await tester.pumpWidget(ReliabilityOsApp(config: config));
    await tester.pumpAndSettle();

    expect(find.text('ReliabilityOS'), findsOneWidget);
    expect(find.text('Foundation ready'), findsOneWidget);
    expect(
      find.text('This build contains no product features yet.'),
      findsOneWidget,
    );
    expect(find.text('Environment: dev'), findsOneWidget);
  });
}
