import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/country.dart';

class LocalStorageService {
  final SharedPreferencesAsync _preferences;

  LocalStorageService({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  static const _favoritesKey = 'rumboec_favorites_v1';

  // Recupera los países guardados en el dispositivo.
  Future<List<Country>> loadFavorites() async {
    final saved = await _preferences.getStringList(_favoritesKey) ?? [];

    return saved.map((item) {
      final json = jsonDecode(item) as Map<String, dynamic>;

      return Country(
        code: json['code'] as String,
        name: json['name'] as String,
        englishName: json['englishName'] as String,
        capitals: List<String>.from(json['capitals'] as List),
        region: json['region'] as String,
        subregion: json['subregion'] as String,
        population: json['population'] as int?,
        flagUrl: json['flagUrl'] as String?,
        languages: List<String>.from(json['languages'] as List),
        currencies: List<String>.from(json['currencies'] as List),
      );
    }).toList();
  }

  // Guarda una copia de cada país evitando duplicados.
  Future<void> saveFavorites(List<Country> countries) async {
    final uniqueCountries = <String, Country>{
      for (final country in countries) country.code: country,
    };

    final saved = uniqueCountries.values.map((country) {
      return jsonEncode({
        'code': country.code,
        'name': country.name,
        'englishName': country.englishName,
        'capitals': country.capitals,
        'region': country.region,
        'subregion': country.subregion,
        'population': country.population,
        'flagUrl': country.flagUrl,
        'languages': country.languages,
        'currencies': country.currencies,
      });
    }).toList();

    await _preferences.setStringList(_favoritesKey, saved);
  }
}
