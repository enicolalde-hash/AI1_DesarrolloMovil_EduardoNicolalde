import 'package:flutter/foundation.dart';

import '../models/country.dart';
import '../services/local_storage_service.dart';

class FavoritesController extends ChangeNotifier {
  static final shared = FavoritesController();

  final LocalStorageService _storage;

  FavoritesController({LocalStorageService? storage})
    : _storage = storage ?? LocalStorageService();

  List<Country> _favorites = [];

  bool _busy = false;
  bool _loaded = false;
  String? _error;

  List<Country> get favorites => List<Country>.unmodifiable(_favorites);

  bool get busy => _busy;
  bool get loaded => _loaded;
  String? get error => _error;

  // Comprueba si un destino ya está guardado.
  bool isFavorite(String code) {
    return _favorites.any((country) => country.code == code);
  }

  // Recupera los favoritos del dispositivo.
  Future<void> load() async {
    if (_busy || _loaded) return;

    _busy = true;
    _error = null;
    notifyListeners();

    try {
      _favorites = await _storage.loadFavorites();
      _loaded = true;
    } catch (_) {
      _error = 'No se pudieron recuperar los favoritos.';
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  // Agrega o elimina un país de los favoritos.
  Future<bool> toggle(Country country) async {
    if (_busy || !_loaded) return false;

    _busy = true;
    _error = null;
    notifyListeners();

    final updated = List<Country>.of(_favorites);

    if (isFavorite(country.code)) {
      updated.removeWhere((item) => item.code == country.code);
    } else {
      updated.add(country);
    }

    try {
      await _storage.saveFavorites(updated);

      _favorites = updated;
      return true;
    } catch (_) {
      _error = 'No se pudo guardar el cambio.';
      return false;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }
}
