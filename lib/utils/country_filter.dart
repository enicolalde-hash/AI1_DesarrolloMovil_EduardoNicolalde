import '../models/country.dart';

// Normaliza el texto para buscar sin depender de las tildes.
String _normalize(String text) {
  const replacements = {
    'á': 'a',
    'é': 'e',
    'í': 'i',
    'ó': 'o',
    'ú': 'u',
    'ü': 'u',
    'ñ': 'n',
  };

  String result = text.toLowerCase().trim();

  for (final entry in replacements.entries) {
    result = result.replaceAll(entry.key, entry.value);
  }

  return result;
}

// Filtra los destinos sin realizar nuevas consultas a la API.
List<Country> filterCountries(
  List<Country> countries, {
  String query = '',
  String? region,
}) {
  final search = _normalize(query);

  return countries.where((country) {
    final matchesRegion = region == null || country.region == region;

    final searchableFields = [
      country.name,
      country.englishName,
      country.code,
      ...country.capitals,
    ];

    final matchesSearch = searchableFields.any(
      (field) => _normalize(field).contains(search),
    );

    return matchesRegion && matchesSearch;
  }).toList();
}
