import 'package:material_ui/material_ui.dart';

class JournalSummary extends StatelessWidget {
  final int count;

  const JournalSummary({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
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
}

class JournalEmptyState extends StatelessWidget {
  const JournalEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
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
}
