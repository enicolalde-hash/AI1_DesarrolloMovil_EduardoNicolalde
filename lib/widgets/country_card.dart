import 'package:material_ui/material_ui.dart';

import '../models/country.dart';

class CountryCard extends StatelessWidget {
  final Country country;

  const CountryCard({super.key, required this.country});

  Widget _flagPlaceholder(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: 76,
      height: 52,
      color: colors.surfaceContainerHighest,
      child: Icon(Icons.public, color: colors.primary),
    );
  }

  @override
  Widget build(BuildContext context) {
    final flagUrl = country.flagUrl;
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: colors.surface,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: flagUrl == null || flagUrl.isEmpty
                  ? _flagPlaceholder(context)
                  : Image.network(
                      flagUrl,
                      width: 76,
                      height: 52,
                      fit: BoxFit.cover,
                      semanticLabel: 'Bandera de ${country.name}',
                      errorBuilder: (context, error, stackTrace) =>
                          _flagPlaceholder(context),
                    ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    country.name,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    country.capitalName,
                    style: TextStyle(color: colors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    country.regionName,
                    style: TextStyle(
                      color: colors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: colors.primary),
          ],
        ),
      ),
    );
  }
}
