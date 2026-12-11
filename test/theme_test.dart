import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ai1_desarrollo_movil/controllers/theme_controller.dart';
import 'package:ai1_desarrollo_movil/main.dart';
import 'package:ai1_desarrollo_movil/theme/rumbo_theme.dart';

import 'helpers/theme_test_preferences.dart';

void main() {
  test('Inicia en modo claro sin una preferencia previa', () async {
    final controller = ThemeController(preferences: ThemeTestPreferences());
    addTearDown(controller.dispose);
    await controller.load();
    expect(controller.loaded, isTrue);
    expect(controller.dark, isFalse);
  });

  test('Recupera el tema elegido y permite volver al modo claro', () async {
    final preferences = ThemeTestPreferences();
    final first = ThemeController(preferences: preferences);
    final restored = ThemeController(preferences: preferences);
    addTearDown(first.dispose);
    addTearDown(restored.dispose);
    await first.load();
    expect(await first.toggle(), isTrue);
    await restored.load();
    expect(restored.dark, isTrue);
    expect(await restored.toggle(), isTrue);
    expect(restored.dark, isFalse);
    final reopened = ThemeController(preferences: preferences);
    addTearDown(reopened.dispose);
    await reopened.load();
    expect(reopened.dark, isFalse);
  });

  test('Mantiene el tema si falla la escritura', () async {
    final preferences = ThemeTestPreferences();
    final controller = ThemeController(preferences: preferences);
    addTearDown(controller.dispose);
    await controller.load();
    preferences.failOnWrite = true;
    expect(await controller.toggle(), isFalse);
    expect(controller.dark, isFalse);
    expect(controller.busy, isFalse);
  });

  testWidgets('El botón cambia el tema general y permite revertirlo', (
    tester,
  ) async {
    final controller = ThemeController(preferences: ThemeTestPreferences());
    addTearDown(controller.dispose);
    await controller.load();
    await tester.pumpWidget(MyApp(themeController: controller));
    await tester.pumpAndSettle();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.light,
    );
    await tester.tap(find.byTooltip('Activar modo oscuro'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
    final homeContext = tester.element(find.text('RumboEC'));
    expect(Theme.of(homeContext).brightness, Brightness.dark);
    expect(
      Theme.of(homeContext).scaffoldBackgroundColor,
      RumboTheme.dark().scaffoldBackgroundColor,
    );
    await tester.tap(find.byTooltip('Activar modo claro'));
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.text('RumboEC'))).brightness,
      Brightness.light,
    );
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
