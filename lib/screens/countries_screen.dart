
import 'package:material_ui/material_ui.dart';

import '../models/country.dart';
import '../services/country_service.dart';
import '../utils/country_filter.dart';
import '../widgets/country_card.dart';
import '../widgets/country_explorer_header.dart';
import 'country_detail_screen.dart';

class CountriesScreen extends StatefulWidget {
  const CountriesScreen({super.key});

  @override
  State<CountriesScreen> createState() => _CountriesScreenState();
}

class _CountriesScreenState extends State<CountriesScreen> {
  final CountryService _service = CountryService();
  final TextEditingController _searchController =
      TextEditingController();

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

  void _refreshCountries() {
    setState(() {
      _countries = _service.fetchCountries();
    });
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
            Icon(
              icon,
              size: 56,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: action,
              child: Text(buttonText),
            ),
          ],
        ),
      ),
    );
  }

  void _openCountry(Country country) {
    FocusScope.of(context).unfocus();

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) =>
            CountryDetailScreen(country: country),
      ),
    );
  }

  Widget _countryList(List<Country> countries) {
    final filtered = filterCountries(
      countries,
      query: _query,
      region: _region,
    );

    return Column(
      children: [
        CountryExplorerHeader(
          countries: countries,
          visibleCount: filtered.length,
          controller: _searchController,
          selectedRegion: _region,
          onQueryChanged: (value) {
            setState(() => _query = value);
          },
          onRegionChanged: (value) {
            setState(() => _region = value);
          },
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
                      onTap: () => _openCountry(country),
                      child: CountryCard(country: country),
                    );
                  },
                ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explorar países'),
        backgroundColor: const Color(0xFF124C49),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Actualizar países',
            onPressed: _refreshCountries,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder<List<Country>>(
          future: _countries,
          builder: (context, snapshot) {
            if (snapshot.connectionState ==
                ConnectionState.waiting) {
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

            return _countryList(countries);
          },
        ),
      ),
    );
  }
}
