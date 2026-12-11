import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Simula el dispositivo, sin modificar los datos reales del emulador.
class JournalTestPreferences extends Fake implements SharedPreferencesAsync {
  final Map<String, List<String>> _data = {};
  bool failOnRead = false;
  bool failOnWrite = false;

  @override
  Future<List<String>?> getStringList(String key) async {
    if (failOnRead) throw StateError('Error de lectura');
    final value = _data[key];
    return value == null ? null : List<String>.of(value);
  }

  @override
  Future<void> setStringList(String key, List<String> value) async {
    if (failOnWrite) throw StateError('Error de escritura');
    _data[key] = List<String>.of(value);
  }
}
