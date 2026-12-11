import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/travel_entry.dart';

class JournalStorageService {
  final SharedPreferencesAsync _preferences;
  static const _journalKey = 'rumboec_journal_v1';

  JournalStorageService({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  Future<List<TravelEntry>> loadEntries() async {
    final saved = await _preferences.getStringList(_journalKey) ?? [];
    return saved.map((item) {
      final json = jsonDecode(item) as Map<String, dynamic>;
      return TravelEntry.fromJson(json);
    }).toList();
  }

  Future<void> saveEntries(List<TravelEntry> entries) async {
    final saved = entries.map((entry) => jsonEncode(entry.toJson())).toList();
    await _preferences.setStringList(_journalKey, saved);
  }
}
