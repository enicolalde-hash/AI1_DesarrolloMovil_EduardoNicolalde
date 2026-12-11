import 'package:flutter/foundation.dart';

import '../models/travel_entry.dart';
import '../services/journal_storage_service.dart';

class JournalController extends ChangeNotifier {
  static final shared = JournalController();
  final JournalStorageService _storage;

  JournalController({JournalStorageService? storage})
    : _storage = storage ?? JournalStorageService();

  List<TravelEntry> _entries = [];
  bool _busy = false;
  bool _loaded = false;
  String? _error;

  List<TravelEntry> get entries => List<TravelEntry>.unmodifiable(_entries);
  bool get busy => _busy;
  bool get loaded => _loaded;
  String? get error => _error;

  // Recupera la bitacora antes de permitir cambios.
  Future<void> load() async {
    if (_busy || _loaded) return;
    _busy = true;
    _error = null;
    notifyListeners();
    try {
      _entries = await _storage.loadEntries();
      _entries.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      _loaded = true;
    } catch (_) {
      _error = 'No se pudo recuperar la bitácora.';
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<bool> add(TravelEntry entry) async {
    if (_busy || !_loaded) return false;
    if (_entries.any((item) => item.id == entry.id)) {
      _error = 'El registro ya existe.';
      notifyListeners();
      return false;
    }
    return _saveEntries([..._entries, entry]);
  }

  // Actualiza el estado visible solo si el guardado fue exitoso.
  Future<bool> _saveEntries(List<TravelEntry> updated) async {
    _busy = true;
    _error = null;
    notifyListeners();
    try {
      updated.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      await _storage.saveEntries(updated);
      _entries = updated;
      return true;
    } catch (_) {
      _error = 'No se pudo guardar el registro.';
      return false;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }
}
