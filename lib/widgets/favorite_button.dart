import 'package:material_ui/material_ui.dart';

import '../controllers/favorites_controller.dart';
import '../models/country.dart';

class FavoriteButton extends StatefulWidget {
  final Country country;

  const FavoriteButton({super.key, required this.country});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  final _controller = FavoritesController.shared;

  @override
  void initState() {
    super.initState();
    _controller.load();
  }

  Future<void> _toggleFavorite() async {
    final success = await _controller.toggle(widget.country);

    if (!mounted) return;

    final selected = _controller.isFavorite(widget.country.code);

    final message = success
        ? selected
              ? '${widget.country.name} se agregó a tus favoritos.'
              : '${widget.country.name} se quitó de tus favoritos.'
        : _controller.error ?? 'No se pudo realizar el cambio.';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        if (_controller.busy) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            ),
          );
        }

        if (!_controller.loaded) {
          return IconButton(
            tooltip: _controller.error ?? 'Cargar favoritos',
            icon: const Icon(Icons.refresh),
            onPressed: _controller.load,
          );
        }

        final selected = _controller.isFavorite(widget.country.code);

        return IconButton(
          tooltip: selected ? 'Quitar de favoritos' : 'Agregar a favoritos',
          icon: Icon(
            selected ? Icons.favorite : Icons.favorite_border,
            color: selected ? const Color(0xFFDCAB52) : Colors.white,
          ),
          onPressed: _toggleFavorite,
        );
      },
    );
  }
}
