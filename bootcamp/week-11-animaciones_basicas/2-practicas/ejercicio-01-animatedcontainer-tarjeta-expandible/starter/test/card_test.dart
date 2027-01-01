// Falla hasta que completes todos los pasos.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ejercicio_01_animatedcontainer_tarjeta_expandible/main.dart';

void main() {
  testWidgets('la tarjeta crece poco a poco, no de golpe', (tester) async {
    await tester.pumpWidget(const MyApp());
    final card = find.byType(AnimatedContainer);
    expect(tester.getSize(card).height, 96);

    await tester.tap(card);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 125));
    expect(tester.getSize(card).height, allOf(greaterThan(96), lessThan(220)));

    await tester.pumpAndSettle();
    expect(tester.getSize(card).height, 220);
    expect(
      find.descendant(of: card, matching: find.byType(AnimatedDefaultTextStyle)),
      findsOneWidget,
    );
  });
}
