// Falla hasta que completes los pasos 1 y 2.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ejercicio_02_hero_entre_pantallas/main.dart';

void main() {
  testWidgets('la lista y el detalle comparten el tag del color', (tester) async {
    await tester.pumpWidget(const MyApp());
    final tags = tester.widgetList<Hero>(find.byType(Hero)).map((hero) => hero.tag).toList();
    expect(tags, ['color-square-0', 'color-square-1', 'color-square-2']);

    await tester.tap(find.text('Verde azulado'));
    await tester.pumpAndSettle();
    final detail = find.descendant(of: find.byType(DetailScreen), matching: find.byType(Hero));
    expect(tester.widget<Hero>(detail).tag, 'color-square-1');
  });
}
