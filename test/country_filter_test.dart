import 'package:flutter_test/flutter_test.dart';

import 'package:ai1_desarrollo_movil/models/country.dart';
import 'package:ai1_desarrollo_movil/utils/country_filter.dart';

void main() {
  final countries = [
    Country.fromJson({
      'cca3': 'ECU',
      'name': {'common': 'Ecuador'},
      'capital': ['Quito'],
      'region': 'Americas',
    }),
    Country.fromJson({
      'cca3': 'JPN',
      'name': {'common': 'Japan'},
      'translations': {
        'spa': {'common': 'Japón'},
      },
      'capital': ['Tokyo'],
      'region': 'Asia',
    }),
    Country.fromJson({
      'cca3': 'ESP',
      'name': {'common': 'Spain'},
      'translations': {
        'spa': {'common': 'España'},
      },
      'capital': ['Madrid'],
      'region': 'Europe',
    }),
  ];

  test('Busca países sin necesidad de escribir tildes', () {
    final result = filterCountries(countries, query: 'Japon');

    expect(result.length, 1);
    expect(result.first.code, 'JPN');
  });

  test('Busca por nombre en inglés, capital y código', () {
    expect(filterCountries(countries, query: 'Japan').single.code, 'JPN');

    expect(filterCountries(countries, query: 'Quito').single.code, 'ECU');

    expect(filterCountries(countries, query: 'esp').single.code, 'ESP');
  });

  test('Combina la búsqueda con el filtro de región', () {
    final result = filterCountries(countries, query: 'Japon', region: 'Asia');

    expect(result.single.code, 'JPN');

    expect(
      filterCountries(countries, query: 'Japon', region: 'Europe'),
      isEmpty,
    );
  });

  test('Controla búsquedas vacías y sin coincidencias', () {
    expect(filterCountries(countries).length, 3);

    expect(filterCountries(countries, query: 'Destino inexistente'), isEmpty);
  });
}
