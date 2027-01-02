/// Comprueba el resultado final en tres anchos. Falla hasta completar los cuatro pasos.
library;

import 'package:ejercicio_01_layout_adaptativo/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> pumpAt(WidgetTester tester, Size size) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MyApp());
}

/// Cuántas tarjetas comparten la primera fila.
int columns(WidgetTester tester) {
  final cards = find.byType(Card);
  final top = tester.getTopLeft(cards.first).dy;
  return cards.evaluate().where((e) => tester.getTopLeft(find.byWidget(e.widget)).dy == top).length;
}

void main() {
  testWidgets('teléfono: barra inferior y una columna', (tester) async {
    await pumpAt(tester, const Size(360, 800));
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(columns(tester), 1);
  });

  testWidgets('ventana media: navegación lateral y dos columnas', (tester) async {
    await pumpAt(tester, const Size(700, 900));
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(columns(tester), 2);
  });

  testWidgets('tableta: tocar un producto cambia el detalle sin navegar', (tester) async {
    await pumpAt(tester, const Size(1200, 800));
    expect(find.text('Detalle del producto 0'), findsOneWidget);

    await tester.tap(find.text('Producto 3'));
    await tester.pumpAndSettle();
    expect(find.text('Detalle del producto 3'), findsOneWidget);
    expect(find.byType(BackButton), findsNothing);
  });
}
