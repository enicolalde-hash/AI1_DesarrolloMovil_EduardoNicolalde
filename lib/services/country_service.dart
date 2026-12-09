import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/country.dart';

class CountryService {
  final http.Client? _client;

  CountryService({http.Client? client}) : _client = client;

  static const _host = 'restcountries.conventus.de';

  static const _fields =
      'cca3,name,translations,capital,region,subregion,'
      'population,flags,languages,currencies';

  Future<List<Country>> fetchCountries() async {
    final url = Uri.https(_host, '/v3.1/all', {'fields': _fields});

    final response = await (_client?.get(url) ?? http.get(url)).timeout(
      const Duration(seconds: 15),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'No se pudieron consultar los países. '
        'Código HTTP: ${response.statusCode}',
      );
    }

    // Decodificamos los datos respetando los caracteres especiales.
    final data = jsonDecode(utf8.decode(response.bodyBytes));

    if (data is! List) {
      throw const FormatException(
        'La respuesta no contiene una lista de países',
      );
    }

    final countries = data
        .map((item) => Country.fromJson(item as Map<String, dynamic>))
        .toList();

    // Ordenamos los destinos por su nombre.
    countries.sort((a, b) => a.name.compareTo(b.name));

    return countries;
  }
}
