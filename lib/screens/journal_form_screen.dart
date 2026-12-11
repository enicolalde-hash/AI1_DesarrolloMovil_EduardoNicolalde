import 'package:material_ui/material_ui.dart';

import '../models/travel_entry.dart';

class JournalFormScreen extends StatefulWidget {
  final TravelEntry? initialEntry;

  const JournalFormScreen({super.key, this.initialEntry});

  @override
  State<JournalFormScreen> createState() => _JournalFormScreenState();
}

class _JournalFormScreenState extends State<JournalFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _destination = TextEditingController();
  final _notes = TextEditingController();
  TravelStatus _status = TravelStatus.planned;

  @override
  void initState() {
    super.initState();
    final entry = widget.initialEntry;
    if (entry != null) {
      _destination.text = entry.destination;
      _notes.text = entry.notes;
      _status = entry.status;
    }
  }

  @override
  void dispose() {
    _destination.dispose();
    _notes.dispose();
    super.dispose();
  }

  String? _validateDestination(String? value) {
    final text = value?.trim() ?? '';
    if (text.length < 3) {
      return 'Escribe un destino de al menos 3 caracteres.';
    }
    if (text.length > 60) {
      return 'El destino debe tener hasta 60 caracteres.';
    }
    return null;
  }

  String? _validateNotes(String? value) {
    final text = value?.trim() ?? '';
    if (text.length < 10) {
      return 'Escribe al menos 10 caracteres en tus notas.';
    }
    if (text.length > 300) {
      return 'Las notas deben tener hasta 300 caracteres.';
    }
    return null;
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now().toUtc();
    final entry = TravelEntry(
      id: widget.initialEntry?.id ?? now.microsecondsSinceEpoch.toString(),
      destination: _destination.text.trim(),
      notes: _notes.text.trim(),
      status: _status,
      createdAt: widget.initialEntry?.createdAt ?? now,
    );

    Navigator.of(context).pop(entry);
  }

  InputDecoration _decoration(String label, IconData icon, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon, color: Theme.of(context).colorScheme.primary),
      filled: true,
      fillColor: Theme.of(context).colorScheme.surface,
      errorMaxLines: 3,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.initialEntry == null ? 'Registrar viaje' : 'Editar viaje',
        ),
        backgroundColor: const Color(0xFF124C49),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF124C49),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Column(
                    children: [
                      Icon(Icons.edit_note, size: 38, color: Color(0xFFDCAB52)),
                      SizedBox(height: 8),
                      Text(
                        'Un destino, una historia',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Registra un lugar que quieres conocer o recordar.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Color(0xFFF4F1E8)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                TextFormField(
                  key: const ValueKey('journal-destination'),
                  controller: _destination,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.next,
                  decoration: _decoration(
                    'Destino',
                    Icons.place_outlined,
                    'Ej. Cusco, Perú',
                  ),
                  validator: _validateDestination,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<TravelStatus>(
                  key: const ValueKey('journal-status'),
                  initialValue: _status,
                  dropdownColor: Theme.of(context).colorScheme.surface,
                  decoration: _decoration(
                    'Estado del viaje',
                    Icons.explore_outlined,
                    'Selecciona',
                  ),
                  items: TravelStatus.values.map((status) {
                    return DropdownMenuItem(
                      value: status,
                      child: Text(status.label),
                    );
                  }).toList(),
                  onChanged: (status) {
                    if (status != null) {
                      setState(() => _status = status);
                    }
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  key: const ValueKey('journal-notes'),
                  controller: _notes,
                  textCapitalization: TextCapitalization.sentences,
                  minLines: 3,
                  maxLines: 5,
                  decoration: _decoration(
                    'Notas del viaje',
                    Icons.notes,
                    '¿Qué quieres recordar?',
                  ),
                  validator: _validateNotes,
                ),
                const SizedBox(height: 22),
                ElevatedButton.icon(
                  key: const ValueKey('journal-save'),
                  onPressed: _save,
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Guardar registro'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF124C49),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancelar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
