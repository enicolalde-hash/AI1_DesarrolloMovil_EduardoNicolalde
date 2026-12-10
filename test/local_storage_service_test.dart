import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ai1_desarrollo_movil/models/country.dart';
import 'package:ai1_desarrollo_movil/services/local_storage_service.dart';

// Almacenamiento simulado para las pruebas.
class FakePreferences extends Fake implements SharedPreferencesAsync {
  final Map<String, List<String>> _data = {};

  @override
  Future<List<String>?> getStringList(String key) async {
    final value = _data[key];
    return value == null ? null : List<String>.of(value);
  }

  @override
  Future<void> setStringList(String key, List<String> value) async {
    _data[key] = List<String>.of(value);
  }
}

void main() {
  late FakePreferences preferences;
  late LocalStorageService storage;

  final ecuador = Country.fromJson({
    'cca3': 'ECU',
    'name': {'common': 'Ecuador'},
    'capital': ['Quito'],
    'region': 'Americas',
    'population': 18103660,
    'languages': {'spa': 'Spanish'},
    'currencies': {
      'USD': {'name': 'United States dollar'},
    },
  });

  final japan = Country.fromJson({
    'cca3': 'JPN',
    'name': {'common': 'Japan'},
    'translations': {
      'spa': {'common': 'Japón'},
    },
    'capital': ['Tokyo'],
    'region': 'Asia',
  });

  setUp(() {
    preferences = FakePreferences();

    storage = LocalStorageService(preferences: preferences);
  });

  test('Inicia sin países favoritos', () async {
    final favorites = await storage.loadFavorites();

    expect(favorites, isEmpty);
  });

  test('Guarda y recupera la información de los países', () async {
    await storage.saveFavorites([ecuador, japan]);

    final newStorage = LocalStorageService(preferences: preferences);

    final favorites = await newStorage.loadFavorites();

    expect(favorites.length, 2);
    expect(favorites.first.code, 'ECU');
    expect(favorites.first.capitalName, 'Quito');
    expect(favorites.first.currencies, contains('USD'));
    expect(favorites.last.name, 'Japón');
    expect(favorites.last.population, isNull);
  });

  test('Evita guardar países duplicados', () async {
    await storage.saveFavorites([ecuador, japan, ecuador]);

    final favorites = await storage.loadFavorites();

    expect(favorites.length, 2);
    expect(
      favorites.map((country) => country.code),
      containsAll(['ECU', 'JPN']),
    );
  });

  test('Permite eliminar los favoritos guardados', () async {
    await storage.saveFavorites([ecuador, japan]);

    await storage.saveFavorites([japan]);

    final favorites = await storage.loadFavorites();

    expect(favorites.length, 1);
    expect(favorites.single.code, 'JPN');
  });
}
