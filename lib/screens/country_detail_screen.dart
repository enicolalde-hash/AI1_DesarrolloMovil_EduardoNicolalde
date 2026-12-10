import 'package:material_ui/material_ui.dart';

import '../models/country.dart';
import '../widgets/favorite_button.dart';

class CountryDetailScreen extends StatelessWidget {
  final Country country;

  const CountryDetailScreen({super.key, required this.country});

  String get populationText {
    final population = country.population;

    if (population == null) {
      return 'No registrada';
    }

    return population.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );
  }

  String listText(List<String> values) {
    return values.isEmpty ? 'No registrados' : values.join(', ');
  }

  Widget flagPlaceholder() {
    return const Icon(Icons.public, size: 100, color: Color(0xFFDCAB52));
  }

  Widget infoItem(IconData icon, String title, String value) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF124C49)),
      title: Text(title),
      subtitle: Text(value),
    );
  }

  @override
  Widget build(BuildContext context) {
    final flagUrl = country.flagUrl;

    return Scaffold(
      appBar: AppBar(
        title: Text(country.name),
        backgroundColor: const Color(0xFF124C49),
        foregroundColor: Colors.white,
        actions: [FavoriteButton(country: country)],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF124C49),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: flagUrl == null || flagUrl.isEmpty
                          ? flagPlaceholder()
                          : Image.network(
                              flagUrl,
                              width: 180,
                              height: 120,
                              fit: BoxFit.contain,
                              semanticLabel: 'Bandera de ${country.name}',
                              errorBuilder: (context, error, stackTrace) {
                                return flagPlaceholder();
                              },
                            ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      country.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 28,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${country.code} · ${country.regionName}',
                      style: const TextStyle(
                        color: Color(0xFFDCAB52),
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Conoce el destino',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF23323D),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                color: Colors.white,
                child: Column(
                  children: [
                    infoItem(
                      Icons.location_city,
                      'Capital',
                      country.capitalName,
                    ),
                    const Divider(height: 1),
                    infoItem(
                      Icons.people_outline,
                      'Población registrada',
                      populationText,
                    ),
                    const Divider(height: 1),
                    infoItem(
                      Icons.language,
                      'Idiomas',
                      listText(country.languages),
                    ),
                    const Divider(height: 1),
                    infoItem(
                      Icons.account_balance_wallet_outlined,
                      'Monedas',
                      listText(country.currencies),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Información de interés para usuarios ecuatorianos.
              Card(
                color: const Color(0xFFEAE3CE),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.explore_outlined,
                            color: Color(0xFF124C49),
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Desde Ecuador',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF124C49),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        country.currencies.isEmpty
                            ? 'No se dispone de información monetaria.'
                            : country.currencies.contains('USD')
                            ? 'Entre las monedas registradas figura '
                                  'el dólar estadounidense (USD).'
                            : 'La información del destino no registra '
                                  'el dólar estadounidense como moneda.',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
