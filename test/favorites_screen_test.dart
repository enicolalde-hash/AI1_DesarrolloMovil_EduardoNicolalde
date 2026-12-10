import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ai1_desarrollo_movil/controllers/favorites_controller.dart';
import 'package:ai1_desarrollo_movil/models/country.dart';
import 'package:ai1_desarrollo_movil/screens/favorites_screen.dart';
import 'package:ai1_desarrollo_movil/services/local_storage_service.dart';

class FavoritesTestStorage extends Fake implements LocalStorageService {
  List<Country> saved = [];

  @override
  Future<List<Country>> loadFavorites() async => List<Country>.of(saved);

  @override
  Future<void> saveFavorites(List<Country> countries) async {
    saved = List<Country>.of(countries);
  }
}

void main() {
  late FavoritesTestStorage storage;
  late FavoritesController controller;

  setUp(() {
    storage = FavoritesTestStorage();
    controller = FavoritesController(storage: storage);
  });

  tearDown(() => controller.dispose());

  testWidgets('Muestra un mensaje cuando no hay destinos guardados', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: FavoritesScreen(controller: controller)),
    );
    await tester.pumpAndSettle();

    expect(find.text('0 destinos guardados'), findsOneWidget);
    expect(find.text('Todavía no tienes destinos favoritos'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Muestra y permite quitar un destino guardado', (tester) async {
    storage.saved = [
      Country.fromJson({
        'cca3': 'ECU',
        'name': {'common': 'Ecuador'},
        'capital': ['Quito'],
        'region': 'Americas',
      }),
    ];

    await tester.pumpWidget(
      MaterialApp(home: FavoritesScreen(controller: controller)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ecuador'), findsOneWidget);
    expect(find.text('1 destino guardado'), findsOneWidget);

    await tester.tap(find.byTooltip('Quitar de favoritos'));
    await tester.pumpAndSettle();

    expect(find.text('0 destinos guardados'), findsOneWidget);
    expect(find.text('Todavía no tienes destinos favoritos'), findsOneWidget);
    expect(storage.saved, isEmpty);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
