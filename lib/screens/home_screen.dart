import 'countries_screen.dart';
import 'favorites_screen.dart';
import 'journal_screen.dart';

import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RumboEC'),
        backgroundColor: const Color(0xFF124C49),
        foregroundColor: Colors.white,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Presentación de la aplicación
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: const Color(0xFF124C49),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.explore_outlined,
                      color: Color(0xFFDCAB52),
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
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF23323D),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Conoce otros países y construye tu propia lista de destinos.',
                style: TextStyle(fontSize: 15),
              ),

              const SizedBox(height: 20),

              Card(
                elevation: 2,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: const Icon(
                    Icons.public,
                    color: Color(0xFF124C49),
                    size: 35,
                  ),
                  title: const Text('Explorador de países'),
                  subtitle: const Text('Descubre nuevos destinos'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (context) => const CountriesScreen(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              Card(
                elevation: 2,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: const Icon(
                    Icons.favorite,
                    color: Color(0xFF124C49),
                    size: 35,
                  ),
                  title: const Text('Mis destinos'),
                  subtitle: const Text('Consulta tus países favoritos'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (context) => const FavoritesScreen(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              Card(
                elevation: 2,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: const Icon(
                    Icons.book_outlined,
                    color: Color(0xFF124C49),
                    size: 35,
                  ),
                  title: const Text('Mi bitácora'),
                  subtitle: const Text('Tus planes y recuerdos de viaje'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (context) => const JournalScreen(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
