/// Cuenta qué widgets se reconstruyen con cada toque. Falla hasta completar los tres pasos.
library;

import 'package:ejercicio_01_reconstrucciones/main.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Ejecuta [action] y devuelve cuántas veces se reconstruyó cada tipo de widget.
Future<Map<Type, int>> rebuildsDuring(WidgetTester tester, Future<void> Function() action) async {
  final counts = <Type, int>{};
  debugOnRebuildDirtyWidget = (element, builtOnce) {
    counts.update(element.widget.runtimeType, (n) => n + 1, ifAbsent: () => 1);
  };
  await action();
  await tester.pump();
  debugOnRebuildDirtyWidget = null;
  return counts;
}

void main() {
  testWidgets('abrir la promoción no reconstruye ni el encabezado ni la lista', (tester) async {
    await tester.pumpWidget(const MyApp());
    final counts = await rebuildsDuring(tester, () => tester.tap(find.text('Ver promoción')));

    expect(find.textContaining('Envío gratis'), findsOneWidget);
    expect(counts[ShopHeader], isNull);
    expect(counts[ProductTile], isNull);
  });

  testWidgets('agregar un producto reconstruye solo su fila y el total', (tester) async {
    await tester.pumpWidget(const MyApp());
    final counts = await rebuildsDuring(
      tester,
      () => tester.tap(find.byTooltip('Agregar producto 1')),
    );

    expect(find.text('En el carrito: 1'), findsOneWidget);
    expect(find.text('Total: 1'), findsOneWidget);
    expect(counts[ProductTile], 1);
    expect(counts[CartCount], 1);
  });
}
