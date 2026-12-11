import 'package:material_ui/material_ui.dart';

import '../models/travel_entry.dart';

enum _JournalAction { status, edit, delete }

class JournalEntryCard extends StatelessWidget {
  final TravelEntry entry;

  final VoidCallback? onChangeStatus;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const JournalEntryCard({
    super.key,
    required this.entry,
    this.onChangeStatus,
    this.onEdit,
    this.onDelete,
  });

  Widget _actions() {
    final visited = entry.status == TravelStatus.visited;
    return PopupMenuButton<_JournalAction>(
      tooltip: 'Opciones de ${entry.destination}',
      enabled: onChangeStatus != null || onEdit != null || onDelete != null,
      onSelected: (action) {
        switch (action) {
          case _JournalAction.status:
            onChangeStatus?.call();
            break;
          case _JournalAction.edit:
            onEdit?.call();
            break;
          case _JournalAction.delete:
            onDelete?.call();
            break;
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: _JournalAction.status,
          enabled: onChangeStatus != null,
          child: Text(visited ? 'Marcar por visitar' : 'Marcar como visitado'),
        ),
        PopupMenuItem(
          value: _JournalAction.edit,
          enabled: onEdit != null,
          child: const Text('Editar registro'),
        ),
        PopupMenuItem(
          value: _JournalAction.delete,
          enabled: onDelete != null,
          child: const Text('Eliminar registro'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final date = entry.createdAt.toLocal();
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return Card(
      color: Theme.of(context).colorScheme.surface,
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
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    entry.destination,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                _actions(),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '${entry.status.label} · $day/$month/${date.year}',
              style: TextStyle(color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(height: 10),
            Text(entry.notes),
          ],
        ),
      ),
    );
  }
}
