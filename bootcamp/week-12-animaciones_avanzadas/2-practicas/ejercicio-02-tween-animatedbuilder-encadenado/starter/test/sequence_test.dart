// Falla hasta que completes todos los pasos.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ejercicio_02_tween_animatedbuilder_encadenado/main.dart';

void main() {
  testWidgets('primero crece y después cambia de color', (tester) async {
    await tester.pumpWidget(const MyApp());
    Finder square(Color color) => find.byWidgetPredicate((widget) =>
        widget is DecoratedBox &&
        widget.decoration == BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)));
    double width(Finder finder) => tester.getBottomRight(finder).dx - tester.getTopLeft(finder).dx;

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(width(square(Colors.indigo.shade200)), closeTo(120, 0.1));

    await tester.pumpAndSettle();
    expect(width(square(Colors.red)), closeTo(120, 0.1));
  });
}
