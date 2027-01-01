// Falla hasta que completes todos los pasos.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ejercicio_01_animationcontroller_basico/main.dart';

void main() {
  testWidgets('cada toque alterna entre crecer y volver', (tester) async {
    await tester.pumpWidget(const MyApp());
    final logo = find.byType(FlutterLogo);
    double scale() => tester
        .widget<ScaleTransition>(find.ancestor(of: logo, matching: find.byType(ScaleTransition)).first)
        .scale
        .value;

    await tester.tap(logo);
    await tester.pumpAndSettle();
    expect(scale(), closeTo(1.4, 0.001));

    await tester.tap(logo);
    await tester.pumpAndSettle();
    expect(scale(), closeTo(1.0, 0.001));
  });
}
