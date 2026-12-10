import 'package:flutter/foundation.dart';

import '../models/travel_entry.dart';

class JournalController extends ChangeNotifier {
  static final shared = JournalController();

  final List<TravelEntry> _entries = [];

  List<TravelEntry> get entries => List<TravelEntry>.unmodifiable(_entries);

  // Mantiene las entradas en memoria hasta incorporar la persistencia.
  void add(TravelEntry entry) {
    if (_entries.any((item) => item.id == entry.id)) {
      throw ArgumentError('La entrada ya existe.');
    }

    _entries.add(entry);
    _entries.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    notifyListeners();
  }
}
