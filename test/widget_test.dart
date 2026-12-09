import 'package:flutter_test/flutter_test.dart';
import 'package:ai1_desarrollo_movil/main.dart';

void main() {
  testWidgets('Muestra la pantalla inicial de RumboEC',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('RumboEC'), findsOneWidget);

    expect(
      find.text('Explora el mundo desde Ecuador'),
      findsOneWidget,
    );
  });
}
