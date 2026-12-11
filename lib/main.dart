import 'package:material_ui/material_ui.dart';

import 'controllers/theme_controller.dart';
import 'screens/home_screen.dart';
import 'theme/rumbo_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = ThemeController();
  // Recuperamos la preferencia antes de mostrar la primera pantalla.
  await controller.load();
  runApp(MyApp(themeController: controller));
}

class MyApp extends StatefulWidget {
  final ThemeController? themeController;

  const MyApp({super.key, this.themeController});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final ThemeController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.themeController ?? ThemeController();
    if (!_controller.loaded) _controller.load();
  }

  @override
  void dispose() {
    if (widget.themeController == null) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) => MaterialApp(
        title: 'RumboEC',
        debugShowCheckedModeBanner: false,
        theme: RumboTheme.light(),
        darkTheme: RumboTheme.dark(),
        themeMode: _controller.dark ? ThemeMode.dark : ThemeMode.light,
        home: HomeScreen(
          onToggleTheme: _controller.toggle,
          themeBusy: _controller.busy || !_controller.loaded,
        ),
      ),
    );
  }
}
