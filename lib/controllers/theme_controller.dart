import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends ChangeNotifier {
  ThemeController({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  final SharedPreferencesAsync _preferences;
  static const _key = 'rumboec_dark_mode_v1';

  bool _dark = false;
  bool _busy = false;
  bool _loaded = false;
  bool _disposed = false;

  bool get dark => _dark;
  bool get busy => _busy;
  bool get loaded => _loaded;

  Future<void> load() async {
    if (_loaded || _busy) return;
    _busy = true;
    _notify();
    try {
      _dark = await _preferences.getBool(_key) ?? false;
    } catch (_) {
      // Si falla la lectura, iniciamos en modo claro.
      _dark = false;
    } finally {
      _loaded = true;
      _busy = false;
      _notify();
    }
  }

  Future<bool> toggle() async {
    if (_busy || !_loaded) return false;
    _busy = true;
    _notify();
    final next = !_dark;
    try {
      await _preferences.setBool(_key, next);
      _dark = next;
      return true;
    } catch (_) {
      return false;
    } finally {
      _busy = false;
      _notify();
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
