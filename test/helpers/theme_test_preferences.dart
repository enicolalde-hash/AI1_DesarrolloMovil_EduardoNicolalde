import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeTestPreferences extends Fake implements SharedPreferencesAsync {
  final Map<String, bool> values = {};
  bool failOnWrite = false;

  @override
  Future<bool?> getBool(String key) async => values[key];

  @override
  Future<void> setBool(String key, bool value) async {
    if (failOnWrite) throw StateError('Error de escritura');
    values[key] = value;
  }
}
