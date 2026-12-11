import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ai1_desarrollo_movil/controllers/journal_controller.dart';
import 'package:ai1_desarrollo_movil/models/travel_entry.dart';
import 'package:ai1_desarrollo_movil/screens/journal_screen.dart';
import 'package:ai1_desarrollo_movil/services/journal_storage_service.dart';

import 'helpers/journal_test_preferences.dart';

void main() {
  final entry = TravelEntry(
    id: 'note-1',
    destination: 'Perú',
    notes: 'Conocer Cusco y su historia.',
    status: TravelStatus.planned,
    createdAt: DateTime.utc(2026, 12, 10),
  );

  test('Convierte un registro de viaje a JSON y lo recupera', () {
    final restored = TravelEntry.fromJson(entry.toJson());

    expect(restored.id, entry.id);
    expect(restored.destination, entry.destination);
    expect(restored.notes, entry.notes);
    expect(restored.status, TravelStatus.planned);
    expect(restored.createdAt, entry.createdAt);
  });

  test('El controlador conserva los registros y evita duplicados', () async {
    final controller = JournalController(
      storage: JournalStorageService(preferences: JournalTestPreferences()),
    );
    addTearDown(controller.dispose);

    await controller.load();
    expect(await controller.add(entry), isTrue);
    expect(controller.entries.single.destination, 'Perú');
    expect(await controller.add(entry), isFalse);
    expect(controller.entries.length, 1);
  });

  testWidgets('Muestra una bitácora vacía y actualiza el listado', (
    tester,
  ) async {
    final controller = JournalController(
      storage: JournalStorageService(preferences: JournalTestPreferences()),
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(home: JournalScreen(controller: controller)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Tu bitácora está vacía'), findsOneWidget);
    expect(find.text('0 registros de viaje'), findsOneWidget);

    expect(await controller.add(entry), isTrue);
    await tester.pumpAndSettle();

    expect(find.text('1 registro de viaje'), findsOneWidget);
    expect(find.text('Perú'), findsOneWidget);
    expect(find.text('Conocer Cusco y su historia.'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
