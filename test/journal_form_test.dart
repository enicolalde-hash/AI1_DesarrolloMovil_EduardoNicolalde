import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ai1_desarrollo_movil/controllers/journal_controller.dart';
import 'package:ai1_desarrollo_movil/models/travel_entry.dart';
import 'package:ai1_desarrollo_movil/screens/journal_screen.dart';
import 'package:ai1_desarrollo_movil/services/journal_storage_service.dart';

import 'helpers/journal_test_preferences.dart';

void main() {
  late JournalController controller;

  setUp(() {
    controller = JournalController(
      storage: JournalStorageService(preferences: JournalTestPreferences()),
    );
  });
  tearDown(() => controller.dispose());

  Future<void> openForm(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(home: JournalScreen(controller: controller)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nuevo registro'));
    await tester.pumpAndSettle();
  }

  Future<void> save(WidgetTester tester) async {
    final button = find.byKey(const ValueKey('journal-save'));
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  testWidgets('Rechaza un destino y notas vacíos', (tester) async {
    await openForm(tester);
    await save(tester);

    expect(find.text('Registrar viaje'), findsOneWidget);
    expect(
      find.text('Escribe un destino de al menos 3 caracteres.'),
      findsOneWidget,
    );
    expect(
      find.text('Escribe al menos 10 caracteres en tus notas.'),
      findsOneWidget,
    );
    expect(controller.entries, isEmpty);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Registra un viaje válido y actualiza la bitácora', (
    tester,
  ) async {
    await openForm(tester);
    await tester.enterText(
      find.byKey(const ValueKey('journal-destination')),
      '  Cusco, Perú  ',
    );
    final status = find.byKey(const ValueKey('journal-status'));
    await tester.ensureVisible(status);
    await tester.tap(status);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Visitado').last);
    await tester.pumpAndSettle();

    final notes = find.byKey(const ValueKey('journal-notes'));
    await tester.ensureVisible(notes);
    await tester.enterText(notes, 'Conocer la historia de Cusco.');
    await save(tester);

    expect(controller.entries.single.destination, 'Cusco, Perú');
    expect(controller.entries.single.status, TravelStatus.visited);
    expect(controller.entries.single.notes, 'Conocer la historia de Cusco.');
    expect(find.text('1 registro de viaje'), findsOneWidget);
    expect(find.text('Cusco, Perú'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Cancelar no crea un registro', (tester) async {
    await openForm(tester);
    final cancel = find.text('Cancelar');
    await tester.ensureVisible(cancel);
    await tester.tap(cancel);
    await tester.pumpAndSettle();

    expect(controller.entries, isEmpty);
    expect(find.text('Tu bitácora está vacía'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
