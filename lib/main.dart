import 'package:material_ui/material_ui.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RumboEC',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF124C49),
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F1E8),
        useMaterial3: true,
      ),

      home: const HomeScreen(),
    );
  }
}
