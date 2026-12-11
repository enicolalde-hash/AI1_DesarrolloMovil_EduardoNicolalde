import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ai1_desarrollo_movil/controllers/theme_controller.dart';
import 'package:ai1_desarrollo_movil/main.dart';

import 'helpers/theme_test_preferences.dart';

void main() {
  testWidgets('Muestra la pantalla inicial de RumboEC', (
    WidgetTester tester,
  ) async {
    final controller = ThemeController(preferences: ThemeTestPreferences());
    addTearDown(controller.dispose);
    await controller.load();
    await tester.pumpWidget(MyApp(themeController: controller));
    expect(find.text('RumboEC'), findsOneWidget);
    expect(find.text('Explora el mundo desde Ecuador'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
