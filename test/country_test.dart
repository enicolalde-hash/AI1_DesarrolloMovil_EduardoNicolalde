import 'package:flutter_test/flutter_test.dart';
import 'package:ai1_desarrollo_movil/models/country.dart';

void main() {
  test('Convierte los datos de un país desde JSON', () {
    final country = Country.fromJson({
      'cca3': 'ECU',
      'name': {'common': 'Ecuador'},
      'translations': {
        'spa': {'common': 'Ecuador'},
      },
      'capital': ['Quito'],
      'region': 'Americas',
      'subregion': 'South America',
      'languages': {'spa': 'Spanish'},
      'currencies': {
        'USD': {'name': 'United States dollar'},
      },
    });

    expect(country.code, 'ECU');
    expect(country.name, 'Ecuador');
    expect(country.capitalName, 'Quito');
    expect(country.currencies, contains('USD'));
  });

  test('Controla los campos opcionales sin información', () {
    final country = Country.fromJson({
      'cca3': 'TST',
      'name': {'common': 'Territorio de prueba'},
    });

    expect(country.capitalName, 'No registrada');
    expect(country.population, isNull);
    expect(country.flagUrl, isNull);
    expect(country.languages, isEmpty);
    expect(country.currencies, isEmpty);
  });
}
