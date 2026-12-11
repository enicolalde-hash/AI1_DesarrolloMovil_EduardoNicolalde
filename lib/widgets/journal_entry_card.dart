import 'package:material_ui/material_ui.dart';

import '../models/travel_entry.dart';

class JournalEntryCard extends StatelessWidget {
  final TravelEntry entry;

  const JournalEntryCard({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    final date = entry.createdAt.toLocal();
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  entry.status == TravelStatus.visited
                      ? Icons.check_circle_outline
                      : Icons.explore_outlined,
                  color: const Color(0xFF124C49),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    entry.destination,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF23323D),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '${entry.status.label} · $day/$month/${date.year}',
              style: const TextStyle(color: Color(0xFF124C49)),
            ),
            const SizedBox(height: 10),
            Text(entry.notes),
          ],
        ),
      ),
    );
  }
}
