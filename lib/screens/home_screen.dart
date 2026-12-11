import 'package:material_ui/material_ui.dart';

import '../theme/rumbo_theme.dart';
import 'countries_screen.dart';
import 'favorites_screen.dart';
import 'journal_screen.dart';

class HomeScreen extends StatelessWidget {
  final Future<bool> Function()? onToggleTheme;
  final bool themeBusy;

  const HomeScreen({super.key, this.onToggleTheme, this.themeBusy = false});

  Future<void> _toggle(BuildContext context) async {
    final success = await onToggleTheme?.call();
    if (!context.mounted || success != false) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('No se pudo guardar el tema. Reintenta.')),
    );
  }

  Widget _destinationCard(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    Widget screen,
  ) {
    return Card(
      elevation: 2,
      color: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Icon(
          icon,
          color: Theme.of(context).colorScheme.primary,
          size: 35,
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () =>
            Navigator.of(context)
                .push(MaterialPageRoute<void>(builder: (context) => screen)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: const Text('RumboEC'),
        backgroundColor: RumboTheme.brand,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: dark ? 'Activar modo claro' : 'Activar modo oscuro',
            icon: Icon(
              dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              color: RumboTheme.gold,
            ),
            onPressed: themeBusy || onToggleTheme == null
                ? null
                : () => _toggle(context),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: RumboTheme.brand,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.explore_outlined,
                      color: RumboTheme.gold,
                      size: 70,
                    ),
                    SizedBox(height: 15),
                    Text(
                      'Explora el mundo desde Ecuador',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Cada destino tiene algo nuevo por descubrir.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFFF4F1E8), fontSize: 15),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'Tu próxima aventura',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Conoce otros países y construye tu propia lista de destinos.',
                style: TextStyle(fontSize: 15),
              ),
              const SizedBox(height: 20),
              _destinationCard(
                context,
                Icons.public,
                'Explorador de países',
                'Descubre nuevos destinos',
                const CountriesScreen(),
              ),
              const SizedBox(height: 10),
              _destinationCard(
                context,
                Icons.favorite,
                'Mis destinos',
                'Consulta tus países favoritos',
                const FavoritesScreen(),
              ),
              const SizedBox(height: 10),
              _destinationCard(
                context,
                Icons.book_outlined,
                'Mi bitácora',
                'Tus planes y recuerdos de viaje',
                const JournalScreen(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
