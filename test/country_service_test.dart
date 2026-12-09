import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:ai1_desarrollo_movil/services/country_service.dart';

void main() {
  test('Obtiene países desde una respuesta HTTP correcta', () async {
    final client = MockClient((request) async {
      return http.Response.bytes(
        utf8.encode(
          jsonEncode([
            {
              'cca3': 'JPN',
              'name': {'common': 'Japan'},
              'translations': {
                'spa': {'common': 'Japón'},
              },
              'capital': ['Tokyo'],
              'region': 'Asia',
            },
          ]),
        ),
        200,
      );
    });

    addTearDown(client.close);

    final service = CountryService(client: client);
    final countries = await service.fetchCountries();

    expect(countries.length, 1);
    expect(countries.first.code, 'JPN');
    expect(countries.first.name, 'Japón');
  });

  test('Detecta errores cuando la API no está disponible', () async {
    final client = MockClient((request) async {
      return http.Response('Servicio no disponible', 503);
    });

    addTearDown(client.close);

    final service = CountryService(client: client);

    await expectLater(service.fetchCountries(), throwsA(isA<Exception>()));
  });
}
