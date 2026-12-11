import 'package:material_ui/material_ui.dart';

// Los encabezados conservan la identidad visual en ambos modos.
class RumboTheme {
  static const brand = Color(0xFF124C49);
  static const gold = Color(0xFFDCAB52);

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final scheme =
        ColorScheme.fromSeed(seedColor: brand, brightness: brightness).copyWith(
          primary: dark ? const Color(0xFF90D4CC) : brand,
          onPrimary: dark ? const Color(0xFF123C39) : Colors.white,
          surface: dark ? const Color(0xFF203337) : Colors.white,
          onSurface: dark ? const Color(0xFFF4F1E8) : const Color(0xFF23323D),
          onSurfaceVariant: dark ? const Color(0xFFBAC9C9) : Colors.black54,
          surfaceContainerHighest: dark
              ? const Color(0xFF294044)
              : const Color(0xFFEAE3CE),
          secondaryContainer: dark
              ? const Color(0xFF35433E)
              : const Color(0xFFEAE3CE),
          onSecondaryContainer: dark
              ? const Color(0xFFF4F1E8)
              : const Color(0xFF23323D),
        );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: dark
          ? const Color(0xFF121F22)
          : const Color(0xFFF4F1E8),
      iconTheme: IconThemeData(color: scheme.primary),
      cardTheme: CardThemeData(
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
      ),
      listTileTheme: ListTileThemeData(iconColor: scheme.primary),
    );
  }
}
