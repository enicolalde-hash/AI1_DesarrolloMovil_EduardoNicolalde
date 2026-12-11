import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeTestPreferences extends Fake implements SharedPreferencesAsync {
  final Map<String, bool> values = {};
  // Permite simular errores sin cambiar la referencia del mapa.
  final Map<String, bool> _failures = {};

  bool get failOnWrite => _failures['write'] ?? false;
  set failOnWrite(bool value) {
    _failures['write'] = value;
  }

  @override
  Future<bool?> getBool(String key) async => values[key];

  @override
  Future<void> setBool(String key, bool value) async {
    if (failOnWrite) throw StateError('Error de escritura');
    values[key] = value;
  }
}
