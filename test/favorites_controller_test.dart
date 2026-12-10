import 'package:flutter_test/flutter_test.dart';

import 'package:ai1_desarrollo_movil/controllers/favorites_controller.dart';
import 'package:ai1_desarrollo_movil/models/country.dart';
import 'package:ai1_desarrollo_movil/services/local_storage_service.dart';

class MemoryStorage extends Fake implements LocalStorageService {
  List<Country> saved = [];
  bool failOnSave = false;

  @override
  Future<List<Country>> loadFavorites() async {
    return List<Country>.of(saved);
  }

  @override
  Future<void> saveFavorites(List<Country> countries) async {
    if (failOnSave) {
      throw StateError('Error de almacenamiento');
    }
    saved = List<Country>.of(countries);
  }
}

void main() {
  late MemoryStorage storage;
  late FavoritesController controller;

  final ecuador = Country.fromJson({
    'cca3': 'ECU',
    'name': {'common': 'Ecuador'},
    'capital': ['Quito'],
    'region': 'Americas',
  });

  setUp(() {
    storage = MemoryStorage();
    controller = FavoritesController(storage: storage);
  });

  tearDown(() {
    controller.dispose();
  });

  test('Agrega y elimina un destino favorito', () async {
    await controller.load();

    expect(controller.isFavorite('ECU'), isFalse);
    expect(await controller.toggle(ecuador), isTrue);
    expect(controller.isFavorite('ECU'), isTrue);
    expect(storage.saved.length, 1);

    expect(await controller.toggle(ecuador), isTrue);
    expect(controller.isFavorite('ECU'), isFalse);
    expect(storage.saved, isEmpty);
  });

  test('Recupera los favoritos guardados', () async {
    await storage.saveFavorites([ecuador]);
    await controller.load();

    expect(controller.loaded, isTrue);
    expect(controller.favorites.length, 1);
    expect(controller.isFavorite('ECU'), isTrue);
  });

  test('Conserva el estado si falla el almacenamiento', () async {
    await controller.load();
    storage.failOnSave = true;

    expect(await controller.toggle(ecuador), isFalse);
    expect(controller.isFavorite('ECU'), isFalse);
    expect(controller.error, isNotNull);
    expect(controller.busy, isFalse);
  });
}
