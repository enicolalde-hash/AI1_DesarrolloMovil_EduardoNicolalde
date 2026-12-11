import 'package:material_ui/material_ui.dart';

import '../controllers/journal_controller.dart';
import '../models/travel_entry.dart';
import '../widgets/journal_entry_card.dart';
import '../widgets/journal_summary.dart';
import 'journal_form_screen.dart';

class JournalScreen extends StatefulWidget {
  final JournalController? controller;

  const JournalScreen({super.key, this.controller});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  late final JournalController _journal;

  @override
  void initState() {
    super.initState();
    _journal = widget.controller ?? JournalController.shared;
    _journal.load();
  }

  Future<void> _openForm([TravelEntry? original]) async {
    if (_journal.busy) return;
    final entry = await Navigator.of(context).push<TravelEntry>(
      MaterialPageRoute<TravelEntry>(
        builder: (context) => JournalFormScreen(initialEntry: original),
      ),
    );
    if (!mounted || entry == null) return;
    await _saveEntry(entry, editing: original != null);
  }

  Future<void> _saveEntry(TravelEntry entry, {required bool editing}) async {
    final success = await (editing
        ? _journal.update(entry)
        : _journal.add(entry));
    _showResult(
      success,
      editing ? 'Registro actualizado.' : 'Registro guardado en tu bitácora.',
      retry: editing ? null : () => _saveEntry(entry, editing: false),
    );
  }

  Future<void> _changeStatus(TravelEntry entry) async {
    final status = entry.status == TravelStatus.planned
        ? TravelStatus.visited
        : TravelStatus.planned;
    final success = await _journal.changeStatus(entry.id, status);
    _showResult(success, 'Estado actualizado: ${status.label}.');
  }

  Future<void> _delete(TravelEntry entry) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar registro'),
        content: Text('¿Eliminar ${entry.destination} de tu bitácora?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;
    final success = await _journal.remove(entry.id);
    _showResult(success, 'Registro eliminado.');
  }

  void _showResult(bool success, String message, {VoidCallback? retry}) {
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          success
              ? message
              : _journal.error ?? 'No se pudo realizar el cambio.',
        ),
        action: !success && retry != null
            ? SnackBarAction(label: 'Reintentar', onPressed: retry)
            : null,
      ),
    );
  }

  Widget _content() {
    if (!_journal.loaded) {
      if (_journal.busy || _journal.error == null) {
        return const Center(child: CircularProgressIndicator());
      }
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_journal.error!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _journal.load,
                child: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    }

    final entries = _journal.entries;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          JournalSummary(count: entries.length),
          if (_journal.busy) const LinearProgressIndicator(),
          const SizedBox(height: 12),
          Expanded(
            child: entries.isEmpty
                ? const JournalEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 76),
                    itemCount: entries.length,
                    itemBuilder: (context, index) => JournalEntryCard(
                      key: ValueKey(entries[index].id),
                      entry: entries[index],
                      onChangeStatus: _journal.busy
                          ? null
                          : () => _changeStatus(entries[index]),
                      onEdit: _journal.busy
                          ? null
                          : () => _openForm(entries[index]),
                      onDelete: _journal.busy
                          ? null
                          : () => _delete(entries[index]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _journal,
      builder: (context, child) => Scaffold(
        appBar: AppBar(
          title: const Text('Mi bitácora'),
          backgroundColor: const Color(0xFF124C49),
          foregroundColor: Colors.white,
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _journal.loaded && !_journal.busy ? _openForm : null,
          backgroundColor: const Color(0xFF124C49),
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add),
          label: const Text('Nuevo registro'),
        ),
        body: SafeArea(child: _content()),
      ),
    );
  }
}
