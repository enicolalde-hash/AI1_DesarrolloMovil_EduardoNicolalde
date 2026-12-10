import 'package:material_ui/material_ui.dart';

import '../controllers/journal_controller.dart';
import '../models/travel_entry.dart';
import 'journal_form_screen.dart';

class JournalScreen extends StatelessWidget {
  final JournalController? controller;

  const JournalScreen({super.key, this.controller});

  Widget _summary(int count) {
    final label = count == 1 ? 'registro de viaje' : 'registros de viaje';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF124C49),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Icon(Icons.book_outlined, size: 36, color: Color(0xFFDCAB52)),
          const SizedBox(height: 10),
          Text(
            '$count $label',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tus planes y recuerdos de viaje en un solo lugar.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFFF4F1E8)),
          ),
        ],
      ),
    );
  }

  Widget _empty() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.edit_note, size: 56, color: Color(0xFF124C49)),
            SizedBox(height: 16),
            Text(
              'Tu bitácora está vacía',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Aquí podrás registrar los destinos que sueñas conocer '
              'y las experiencias de tus viajes.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _entryCard(TravelEntry entry) {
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

  Future<void> _openForm(
    BuildContext context,
    JournalController journal,
  ) async {
    final entry = await Navigator.of(context).push<TravelEntry>(
      MaterialPageRoute<TravelEntry>(
        builder: (context) => const JournalFormScreen(),
      ),
    );
    if (!context.mounted || entry == null) return;

    journal.add(entry);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Registro agregado a tu bitácora.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final journal = controller ?? JournalController.shared;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi bitácora'),
        backgroundColor: const Color(0xFF124C49),
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(context, journal),
        backgroundColor: const Color(0xFF124C49),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Nuevo registro'),
      ),
      body: SafeArea(
        child: AnimatedBuilder(
          animation: journal,
          builder: (context, child) {
            final entries = journal.entries;
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _summary(entries.length),
                  const SizedBox(height: 12),
                  Expanded(
                    child: entries.isEmpty
                        ? _empty()
                        : ListView.builder(
                            padding: const EdgeInsets.only(bottom: 76),
                            itemCount: entries.length,
                            itemBuilder: (context, index) =>
                                _entryCard(entries[index]),
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
