import 'package:material_ui/material_ui.dart';

import '../models/country.dart';
import '../services/country_service.dart';
import '../utils/country_filter.dart';
import '../widgets/country_card.dart';
import 'country_detail_screen.dart';

class CountriesScreen extends StatefulWidget {
  const CountriesScreen({super.key});

  @override
  State<CountriesScreen> createState() => _CountriesScreenState();
}

class _CountriesScreenState extends State<CountriesScreen> {
  final CountryService _service = CountryService();
  final TextEditingController _searchController = TextEditingController();

  late Future<List<Country>> _countries;

  String _query = '';
  String? _region;

  @override
  void initState() {
    super.initState();
    _countries = _service.fetchCountries();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _retry() {
    _searchController.clear();

    setState(() {
      _query = '';
      _region = null;
      _countries = _service.fetchCountries();
    });
  }

  void _clearFilters() {
    _searchController.clear();

    setState(() {
      _query = '';
      _region = null;
    });
  }

  // Presenta la cantidad de destinos disponibles.
  Widget _summary(int total, int visible) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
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
          const SizedBox(height: 6),
          Text(
            total == visible
                ? '$total destinos'
                : '$visible de $total destinos',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'Encuentra tu próxima aventura',
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }

  // Controles de búsqueda y selección de regiones.
  Widget _filters(List<Country> countries) {
    final regions = <String, String>{
      for (final country in countries)
        if (country.region.isNotEmpty) country.region: country.regionName,
    };

    final entries = regions.entries.toList()
      ..sort((a, b) => a.value.compareTo(b.value));

    return Column(
      children: [
        TextField(
          controller: _searchController,
          onChanged: (value) {
            setState(() => _query = value);
          },
          decoration: InputDecoration(
            hintText: 'Buscar país o capital...',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _query = '');
                    },
                  ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _region ?? '',
              isExpanded: true,
              items: [
                const DropdownMenuItem(
                  value: '',
                  child: Text('Todas las regiones'),
                ),
                ...entries.map(
                  (entry) => DropdownMenuItem(
                    value: entry.key,
                    child: Text(entry.value),
                  ),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _region = value == '' ? null : value;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _message(
    IconData icon,
    String message,
    String buttonText,
    VoidCallback action,
  ) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: const Color(0xFF124C49)),
            const SizedBox(height: 16),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: action, child: Text(buttonText)),
          ],
        ),
      ),
    );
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
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 20),
                    Text('Descubriendo nuevos destinos...'),
                  ],
                ),
              );
            }

            if (snapshot.hasError) {
              return _message(
                Icons.cloud_off,
                'No pudimos consultar los destinos. '
                    'Revisa tu conexión.',
                'Reintentar',
                _retry,
              );
            }

            final countries = snapshot.data ?? [];

            if (countries.isEmpty) {
              return _message(
                Icons.public,
                'No hay destinos disponibles.',
                'Volver a consultar',
                _retry,
              );
            }

            final filtered = filterCountries(
              countries,
              query: _query,
              region: _region,
            );

            final keyboardVisible =
                MediaQuery.of(context).viewInsets.bottom > 0;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      if (!keyboardVisible) ...[
                        _summary(countries.length, filtered.length),
                        const SizedBox(height: 12),
                      ],
                      _filters(countries),
                    ],
                  ),
                ),
                Expanded(
                  child: filtered.isEmpty
                      ? _message(
                          Icons.search_off,
                          'No encontramos destinos con esos criterios.',
                          'Limpiar filtros',
                          _clearFilters,
                        )
                      : ListView.builder(
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),
                          itemCount: filtered.length,
                          itemBuilder: (context, index) {
                            final country = filtered[index];

                            return InkWell(
                              borderRadius: BorderRadius.circular(16),
                              onTap: () {
                                FocusScope.of(context).unfocus();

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
