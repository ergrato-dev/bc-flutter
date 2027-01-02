/// Mide lo que se construye, se decodifica y se repinta. Cada test corresponde a un paso.
library;

import 'package:ejercicio_02_listas_imagenes_y_pintura/main.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('paso 1: la lista crea las filas a medida que se necesitan', (tester) async {
    await tester.pumpWidget(const MyApp());
    final list = tester.widget<ListView>(find.byType(ListView));
    expect(list.childrenDelegate, isA<SliverChildBuilderDelegate>());
    expect(list.itemExtent, 72);

    expect(find.byType(PhotoTile, skipOffstage: false).evaluate().length, lessThan(40));
  });

  testWidgets('paso 2: la foto se decodifica al tamaño en que se muestra', (tester) async {
    await tester.pumpWidget(const MyApp());
    final provider = tester.widget<Image>(find.byType(Image).first).image;
    expect(provider, isA<ResizeImage>());
    expect((provider as ResizeImage).width, (56 * tester.view.devicePixelRatio).round());
  });

  testWidgets('paso 3: el punto que late no repinta la gráfica', (tester) async {
    await tester.pumpWidget(const MyApp());
    final before = ChartPainter.paintCount;
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(ChartPainter.paintCount, before);
  });
}
