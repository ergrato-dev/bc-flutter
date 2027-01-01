// Falla hasta que completes todos los pasos.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ejercicio_03_custompainter_animado/main.dart';

void main() {
  testWidgets('el anillo se repinta solo en cada frame', (tester) async {
    await tester.pumpWidget(const MyApp());
    final ring = tester.widget<CustomPaint>(
      find.byWidgetPredicate((widget) => widget is CustomPaint && widget.size == const Size(80, 80)),
    );
    var repaints = 0;
    ring.painter!.addListener(() => repaints++);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
    expect(repaints, greaterThan(0));
  });
}
