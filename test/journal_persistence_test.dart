import 'package:flutter_test/flutter_test.dart';

import 'package:ai1_desarrollo_movil/controllers/journal_controller.dart';
import 'package:ai1_desarrollo_movil/models/country.dart';
import 'package:ai1_desarrollo_movil/models/travel_entry.dart';
import 'package:ai1_desarrollo_movil/services/journal_storage_service.dart';
import 'package:ai1_desarrollo_movil/services/local_storage_service.dart';

import 'helpers/journal_test_preferences.dart';

void main() {
  late JournalTestPreferences preferences;
  late JournalController controller;

  final entry = TravelEntry(
    id: 'travel-1',
    destination: 'Cuenca, Ecuador',
    notes: 'Conocer su centro histórico. 😄',
    status: TravelStatus.planned,
    createdAt: DateTime.utc(2026, 12, 10, 15),
  );
  final other = TravelEntry(
    id: 'travel-2',
    destination: 'Manabí, Ecuador',
    notes: 'Recuerdos de un viaje a la costa.',
    status: TravelStatus.visited,
    createdAt: DateTime.utc(2026, 12, 11),
  );

  setUp(() {
    preferences = JournalTestPreferences();
    controller = JournalController(
      storage: JournalStorageService(preferences: preferences),
    );
  });

  tearDown(() => controller.dispose());

  test('Carga una bitácora vacía cuando no hay registros', () async {
    await controller.load();
    expect(controller.loaded, isTrue);
    expect(controller.busy, isFalse);
    expect(controller.entries, isEmpty);
  });

  test(
    'Recupera los registros en otro controlador sin afectar favoritos',
    () async {
      final favorites = LocalStorageService(preferences: preferences);
      await favorites.saveFavorites([
        Country.fromJson({
          'cca3': 'ECU',
          'name': {'common': 'Ecuador'},
        }),
      ]);
      await controller.load();
      expect(await controller.add(entry), isTrue);
      expect(await controller.add(other), isTrue);

      final restored = JournalController(
        storage: JournalStorageService(preferences: preferences),
      );
      addTearDown(restored.dispose);
      await restored.load();

      expect(restored.entries.map((item) => item.id), ['travel-2', 'travel-1']);
      expect(restored.entries.last.toJson(), entry.toJson());
      expect(restored.entries.first.status, TravelStatus.visited);
      expect((await favorites.loadFavorites()).single.code, 'ECU');
    },
  );

  test('Un error de escritura no altera los registros guardados', () async {
    await controller.load();
    expect(await controller.add(entry), isTrue);
    preferences.failOnWrite = true;

    expect(await controller.add(other), isFalse);
    expect(controller.entries.single.id, entry.id);
    expect(controller.error, isNotNull);
    expect(controller.busy, isFalse);
    expect(
      (await JournalStorageService(
        preferences: preferences,
      ).loadEntries()).single.id,
      entry.id,
    );
  });

  test('Si falla la lectura, bloquea cambios y permite reintentar', () async {
    final storage = JournalStorageService(preferences: preferences);
    await storage.saveEntries([entry]);
    preferences.failOnRead = true;
    await controller.load();

    expect(controller.loaded, isFalse);
    expect(controller.error, isNotNull);
    expect(await controller.add(other), isFalse);
    preferences.failOnRead = false;
    await controller.load();

    expect(controller.loaded, isTrue);
    expect(controller.entries.single.id, entry.id);
    expect(controller.error, isNull);
  });
}
