import 'package:material_ui/material_ui.dart';

import 'country_detail_screen.dart';

import '../models/country.dart';
import '../services/country_service.dart';
import '../widgets/country_card.dart';

class CountriesScreen extends StatefulWidget {
  const CountriesScreen({super.key});

  @override
  State<CountriesScreen> createState() => _CountriesScreenState();
}

class _CountriesScreenState extends State<CountriesScreen> {
  final CountryService _service = CountryService();

  late Future<List<Country>> _countries;

  @override
  void initState() {
    super.initState();
    _countries = _service.fetchCountries();
  }

  // Permite consultar nuevamente los datos.
  void _retry() {
    setState(() {
      _countries = _service.fetchCountries();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explorar países'),
        backgroundColor: const Color(0xFF124C49),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: FutureBuilder<List<Country>>(
          future: _countries,
          builder: (context, snapshot) {
            // Estado de carga.
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 20),
                    Text('Descubriendo nuevos destinos...'),
                  ],
                ),
              );
            }

            // Estado de error.
            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.cloud_off,
                        size: 60,
                        color: Color(0xFF124C49),
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        'No pudimos consultar los destinos.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Revisa tu conexión e intenta nuevamente.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: _retry,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Reintentar'),
                      ),
                    ],
                  ),
                ),
              );
            }

            final countries = snapshot.data ?? [];

            if (countries.isEmpty) {
              return const Center(
                child: Text('No encontramos destinos disponibles.'),
              );
            }

            return Column(
              children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF124C49),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'TU MAPA DEL MUNDO',
                        style: TextStyle(
                          color: Color(0xFFDCAB52),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${countries.length} destinos',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'Países y territorios por descubrir',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    itemCount: countries.length,
                    itemBuilder: (context, index) {
                      final country = countries[index];

                      return InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) =>
                                  CountryDetailScreen(country: country),
                            ),
                          );
                        },
                        child: CountryCard(country: country),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
