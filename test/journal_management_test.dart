import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ai1_desarrollo_movil/controllers/journal_controller.dart';
import 'package:ai1_desarrollo_movil/models/travel_entry.dart';
import 'package:ai1_desarrollo_movil/screens/journal_screen.dart';
import 'package:ai1_desarrollo_movil/services/journal_storage_service.dart';

import 'helpers/journal_test_preferences.dart';

void main() {
  late JournalTestPreferences preferences;
  late JournalStorageService storage;
  late JournalController controller;
  final entry = TravelEntry(
    id: 'travel-1',
    destination: 'Cuenca, Ecuador',
    notes: 'Conocer el centro historico.',
    status: TravelStatus.planned,
    createdAt: DateTime.utc(2026, 12, 10, 15),
  );

  setUp(() async {
    preferences = JournalTestPreferences();
    storage = JournalStorageService(preferences: preferences);
    await storage.saveEntries([entry]);
    controller = JournalController(storage: storage);
    await controller.load();
  });
  tearDown(() => controller.dispose());

  test('Cambia el estado en ambos sentidos y conserva la fecha', () async {
    expect(
      await controller.changeStatus(entry.id, TravelStatus.visited),
      isTrue,
    );
    final saved = (await storage.loadEntries()).single;
    expect(saved.status, TravelStatus.visited);
    expect(saved.id, entry.id);
    expect(saved.createdAt, entry.createdAt);
    expect(saved.notes, entry.notes);
    expect(
      await controller.changeStatus(entry.id, TravelStatus.planned),
      isTrue,
    );
    expect((await storage.loadEntries()).single.status, TravelStatus.planned);
  });

  test('Edita y elimina registros sin crear duplicados', () async {
    final changed = entry.copyWith(notes: 'Regresar en las vacaciones.');
    expect(await controller.update(changed), isTrue);
    expect(controller.entries.single.toJson(), changed.toJson());
    expect((await storage.loadEntries()).single.toJson(), changed.toJson());
    expect(await controller.remove(entry.id), isTrue);
    final restored = JournalController(storage: storage);
    addTearDown(restored.dispose);
    await restored.load();
    expect(restored.entries, isEmpty);
    expect(await controller.remove('no-existe'), isFalse);
  });

  test('Un fallo de escritura conserva el registro original', () async {
    preferences.failOnWrite = true;
    expect(
      await controller.changeStatus(entry.id, TravelStatus.visited),
      isFalse,
    );
    expect(
      await controller.update(entry.copyWith(notes: 'Otra nota de viaje.')),
      isFalse,
    );
    expect(await controller.remove(entry.id), isFalse);
    expect(controller.entries.single.toJson(), entry.toJson());
    expect((await storage.loadEntries()).single.toJson(), entry.toJson());
    expect(controller.busy, isFalse);
  });

  Future<void> openMenu(WidgetTester tester, String action) async {
    await tester.tap(find.byTooltip('Opciones de Cuenca, Ecuador'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(action));
    await tester.pumpAndSettle();
  }

  Future<void> openJournal(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(home: JournalScreen(controller: controller)),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('El menu cambia el estado del viaje', (tester) async {
    await openJournal(tester);
    await openMenu(tester, 'Marcar como visitado');
    expect(controller.entries.single.status, TravelStatus.visited);
    expect(find.textContaining('Visitado \u00b7'), findsOneWidget);
    await openMenu(tester, 'Marcar por visitar');
    expect(controller.entries.single.status, TravelStatus.planned);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Editar recupera los campos y mantiene el identificador', (
    tester,
  ) async {
    await openJournal(tester);
    await openMenu(tester, 'Editar registro');
    expect(find.text('Editar viaje'), findsOneWidget);
    final destination = find.byKey(const ValueKey('journal-destination'));
    final notes = find.byKey(const ValueKey('journal-notes'));
    expect(
      tester.widget<TextFormField>(destination).controller!.text,
      entry.destination,
    );
    expect(tester.widget<TextFormField>(notes).controller!.text, entry.notes);
    await tester.ensureVisible(notes);
    await tester.enterText(notes, 'Una nueva nota para este viaje.');
    final save = find.byKey(const ValueKey('journal-save'));
    await tester.ensureVisible(save);
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(controller.entries.single.id, entry.id);
    expect(controller.entries.single.createdAt, entry.createdAt);
    expect(controller.entries.single.notes, 'Una nueva nota para este viaje.');
    expect(find.text('1 registro de viaje'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Eliminar exige confirmacion y permite cancelar', (tester) async {
    await openJournal(tester);
    await openMenu(tester, 'Eliminar registro');
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(controller.entries.length, 1);
    await openMenu(tester, 'Eliminar registro');
    await tester.tap(find.text('Eliminar'));
    await tester.pumpAndSettle();
    expect(controller.entries, isEmpty);
    expect(find.text('0 registros de viaje'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
