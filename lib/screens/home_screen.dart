import 'package:material_ui/material_ui.dart';

import '../theme/rumbo_theme.dart';
import 'countries_screen.dart';
import 'favorites_screen.dart';
import 'journal_screen.dart';

class HomeScreen extends StatelessWidget {
  final Future<bool> Function()? onToggleTheme;
  final bool themeBusy;

  const HomeScreen({
    super.key,
    this.onToggleTheme,
    this.themeBusy = false,
  });

  Future<void> _toggle(BuildContext context) async {
    final success = await onToggleTheme?.call();

    if (!context.mounted || success != false) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('No se pudo guardar el tema. Reintenta.'),
      ),
    );
  }

  Widget _destinationCard(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    Widget screen,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      elevation: 1,
      color: colors.surface,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: colors.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (context) => screen,
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  icon,
                  color: colors.onPrimaryContainer,
                  size: 29,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: colors.primary,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'RumboEC',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: RumboTheme.brand,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: dark ? 'Activar modo claro' : 'Activar modo oscuro',
            icon: Icon(
              dark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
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
              // Encabezado principal
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      RumboTheme.brand,
                      Color(0xFF245D69),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.travel_explore_rounded,
                      color: RumboTheme.gold,
                      size: 65,
                    ),
                    SizedBox(height: 15),
                    Text(
                      'Explora el mundo desde Ecuador',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Descubre nuevos lugares, guarda tus destinos favoritos '
                      'y crea recuerdos inolvidables.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFFF4F1E8),
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Título de navegación
              const Text(
                'Descubre RumboEC',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                'Todo lo que necesitas para organizar tus viajes.',
                style: TextStyle(
                  fontSize: 14,
                  color: colors.onSurfaceVariant,
                ),
              ),

              const SizedBox(height: 20),

              // Opciones principales
              _destinationCard(
                context,
                Icons.public_rounded,
                'Explorador de países',
                'Descubre nuevos destinos alrededor del mundo.',
                const CountriesScreen(),
              ),

              const SizedBox(height: 13),

              _destinationCard(
                context,
                Icons.favorite_rounded,
                'Mis destinos',
                'Consulta todos tus países favoritos.',
                const FavoritesScreen(),
              ),

              const SizedBox(height: 13),

              _destinationCard(
                context,
                Icons.auto_stories_rounded,
                'Mi bitácora',
                'Organiza tus planes y recuerdos de viaje.',
                const JournalScreen(),
              ),

              const SizedBox(height: 25),

              // Mensaje final
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.flight_takeoff_rounded,
                      size: 32,
                      color: colors.onSecondaryContainer,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        'El mundo está lleno de lugares por descubrir. '
                        '¡Prepara tu próxima aventura!',
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.4,
                          color: colors.onSecondaryContainer,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
