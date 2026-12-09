import 'package:material_ui/material_ui.dart';

import '../models/country.dart';

class CountryCard extends StatelessWidget {
  final Country country;

  const CountryCard({super.key, required this.country});

  String get regionName {
    const regions = {
      'Americas': 'América',
      'Europe': 'Europa',
      'Africa': 'África',
      'Asia': 'Asia',
      'Oceania': 'Oceanía',
      'Antarctic': 'Antártida',
    };

    return regions[country.region] ?? country.region;
  }

  Widget _flagPlaceholder() {
    return Container(
      width: 76,
      height: 52,
      color: const Color(0xFFF4F1E8),
      child: const Icon(Icons.public, color: Color(0xFF124C49)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final flagUrl = country.flagUrl;

    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: flagUrl == null || flagUrl.isEmpty
                  ? _flagPlaceholder()
                  : Image.network(
                      flagUrl,
                      width: 76,
                      height: 52,
                      fit: BoxFit.cover,
                      semanticLabel: 'Bandera de ${country.name}',
                      errorBuilder: (context, error, stackTrace) {
                        return _flagPlaceholder();
                      },
                    ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    country.name,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF23323D),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    country.capitalName,
                    style: const TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    regionName,
                    style: const TextStyle(
                      color: Color(0xFF124C49),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
