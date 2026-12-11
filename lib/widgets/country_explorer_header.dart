import 'package:material_ui/material_ui.dart';

import '../models/country.dart';

class CountryExplorerHeader extends StatelessWidget {
  final List<Country> countries;
  final int visibleCount;
  final TextEditingController controller;
  final String? selectedRegion;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<String?> onRegionChanged;

  const CountryExplorerHeader({
    super.key,
    required this.countries,
    required this.visibleCount,
    required this.controller,
    required this.selectedRegion,
    required this.onQueryChanged,
    required this.onRegionChanged,
  });

  Widget _summary() {
    final total = countries.length;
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
            total == visibleCount
                ? '$total destinos'
                : '$visibleCount de $total destinos',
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

  Widget _searchField(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onQueryChanged,
      decoration: InputDecoration(
        hintText: 'Buscar país o capital...',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: controller.text.isEmpty
            ? null
            : IconButton(
                icon: const Icon(Icons.close),
                tooltip: 'Limpiar búsqueda',
                onPressed: () {
                  controller.clear();
                  onQueryChanged('');
                },
              ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surface,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  Widget _regionSelector(BuildContext context) {
    final regions = <String, String>{
      for (final country in countries)
        if (country.region.isNotEmpty) country.region: country.regionName,
    };
    final entries = regions.entries.toList()
      ..sort((a, b) => a.value.compareTo(b.value));
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedRegion ?? '',
          isExpanded: true,
          dropdownColor: colors.surface,
          items: [
            const DropdownMenuItem(
              value: '',
              child: Text('Todas las regiones'),
            ),
            ...entries.map(
              (entry) =>
                  DropdownMenuItem(value: entry.key, child: Text(entry.value)),
            ),
          ],
          onChanged: (value) => onRegionChanged(value == '' ? null : value),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final keyboardVisible = MediaQuery.of(context).viewInsets.bottom > 0;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          if (!keyboardVisible) ...[_summary(), const SizedBox(height: 12)],
          _searchField(context),
          const SizedBox(height: 8),
          _regionSelector(context),
        ],
      ),
    );
  }
}
