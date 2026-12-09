class Country {
  final String code;
  final String name;
  final String englishName;
  final List<String> capitals;
  final String region;
  final String subregion;
  final int? population;
  final String? flagUrl;
  final List<String> languages;
  final List<String> currencies;

  const Country({
    required this.code,
    required this.name,
    required this.englishName,
    required this.capitals,
    required this.region,
    required this.subregion,
    required this.population,
    required this.flagUrl,
    required this.languages,
    required this.currencies,
  });

  // Convierte la información de la API en un objeto Country.
  factory Country.fromJson(Map<String, dynamic> json) {
    final names = json['name'] as Map<String, dynamic>?;
    final translations = json['translations'] as Map<String, dynamic>?;
    final spanish = translations?['spa'] as Map<String, dynamic>?;

    final flags = json['flags'] as Map<String, dynamic>?;
    final languageData = json['languages'] as Map<String, dynamic>?;
    final currencyData = json['currencies'] as Map<String, dynamic>?;

    final code = json['cca3'] as String?;

    if (code == null || code.trim().isEmpty) {
      throw const FormatException('País sin código de identificación');
    }

    final englishName = names?['common'] as String? ?? code;

    return Country(
      code: code,
      name: spanish?['common'] as String? ?? englishName,
      englishName: englishName,
      capitals: (json['capital'] as List<dynamic>? ?? [])
          .whereType<String>()
          .toList(),
      region: json['region'] as String? ?? 'Sin región',
      subregion: json['subregion'] as String? ?? '',
      population: (json['population'] as num?)?.toInt(),
      flagUrl: flags?['png'] as String?,
      languages: languageData?.values.whereType<String>().toList() ?? [],
      currencies: currencyData?.keys.toList() ?? [],
    );
  }

  // Algunos territorios no tienen una capital registrada.
  String get capitalName {
    return capitals.isEmpty ? 'No registrada' : capitals.join(', ');
  }

  String get regionName {
    const regions = {
      'Americas': 'América',
      'Europe': 'Europa',
      'Africa': 'África',
      'Asia': 'Asia',
      'Oceania': 'Oceanía',
      'Antarctic': 'Antártida',
    };

    return regions[region] ?? region;
  }
}
