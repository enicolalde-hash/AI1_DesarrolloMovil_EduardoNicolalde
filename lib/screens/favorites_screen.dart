import 'package:material_ui/material_ui.dart';

import '../controllers/favorites_controller.dart';
import '../models/country.dart';
import '../widgets/country_card.dart';
import 'country_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  final FavoritesController? controller;

  const FavoritesScreen({super.key, this.controller});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late final FavoritesController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? FavoritesController.shared;
    _controller.load();
  }

  Future<void> _removeFavorite(Country country) async {
    if (_controller.busy || !_controller.isFavorite(country.code)) return;

    final success = await _controller.toggle(country);
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? '${country.name} se quitó de tus favoritos.'
              : _controller.error ?? 'No se pudo quitar el destino.',
        ),
      ),
    );
  }

  void _openCountry(Country country) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => CountryDetailScreen(country: country),
      ),
    );
  }

  Widget _summary(int count) {
    final label = count == 1 ? 'destino guardado' : 'destinos guardados';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF124C49),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Icon(Icons.favorite, color: Color(0xFFDCAB52), size: 36),
          const SizedBox(height: 8),
          Text(
            '$count $label',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Consulta tus destinos guardados sin conexión.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFFF4F1E8)),
          ),
        ],
      ),
    );
  }

  Widget _empty() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite_border, size: 56, color: Color(0xFF124C49)),
            SizedBox(height: 16),
            Text(
              'Todavía no tienes destinos favoritos',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Explora un país y presiona el corazón para guardarlo aquí.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _content() {
    if (!_controller.loaded) {
      if (_controller.busy || _controller.error == null) {
        return const Center(child: CircularProgressIndicator());
      }

      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_controller.error!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _controller.load,
                child: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    }

    final favorites = _controller.favorites;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _summary(favorites.length),
          const SizedBox(height: 12),
          Expanded(
            child: favorites.isEmpty
                ? _empty()
                : ListView.builder(
                    itemCount: favorites.length,
                    itemBuilder: (context, index) {
                      final country = favorites[index];
                      return Row(
                        key: ValueKey(country.code),
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () => _openCountry(country),
                              child: CountryCard(country: country),
                            ),
                          ),
                          IconButton(
                            tooltip: 'Quitar de favoritos',
                            color: const Color(0xFF124C49),
                            icon: const Icon(Icons.delete_outline),
                            onPressed: _controller.busy
                                ? null
                                : () => _removeFavorite(country),
                          ),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis destinos'),
        backgroundColor: const Color(0xFF124C49),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) => _content(),
        ),
      ),
    );
  }
}
