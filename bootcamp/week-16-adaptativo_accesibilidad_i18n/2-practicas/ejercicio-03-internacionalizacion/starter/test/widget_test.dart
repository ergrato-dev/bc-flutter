/// La misma pantalla con el teléfono en dos idiomas. Falla hasta completar los cuatro pasos.
library;

import 'package:ejercicio_03_internacionalizacion/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> pumpIn(WidgetTester tester, String language) async {
  tester.platformDispatcher.localesTestValue = [Locale(language)];
  addTearDown(tester.platformDispatcher.clearAllTestValues);
  await tester.pumpWidget(const MyApp());
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('español', (tester) async {
    await pumpIn(tester, 'es');
    expect(find.text('Tu pedido está vacío'), findsOneWidget);
    expect(find.text('Entrega: 15 de marzo de 2027'), findsOneWidget);

    await tester.tap(find.byTooltip('Agregar producto'));
    await tester.pump();
    expect(find.text('1 producto'), findsOneWidget);
    expect(find.textContaining('12.500'), findsOneWidget);
  });

  testWidgets('inglés', (tester) async {
    await pumpIn(tester, 'en');
    expect(find.text('Your order'), findsOneWidget);
    expect(find.text('Delivery: March 15, 2027'), findsOneWidget);

    await tester.tap(find.byTooltip('Add item'));
    await tester.tap(find.byTooltip('Add item'));
    await tester.pump();
    expect(find.text('2 items'), findsOneWidget);
    expect(find.textContaining('25,000'), findsOneWidget);
  });

  testWidgets('un idioma sin traducir usa español', (tester) async {
    await pumpIn(tester, 'fr');
    expect(find.text('Tu pedido'), findsOneWidget);
  });
}
