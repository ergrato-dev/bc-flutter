// Estos tests fallan hasta que completes los TODOs. No los modifiques: sirven para cualquier dominio.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:domain_list_app/data/sample_items.dart';
import 'package:domain_list_app/main.dart';
import 'package:domain_list_app/widgets/item_card.dart';

void main() {
  testWidgets('muestra los elementos y el título de tu dominio', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(sampleItems.length, greaterThanOrEqualTo(4));
    expect(find.widgetWithText(ItemCard, sampleItems.first.name), findsOneWidget);
    expect(find.text('Mi Dominio'), findsNothing);
  });

  testWidgets('el buscador filtra por nombre sin distinguir mayúsculas', (tester) async {
    await tester.pumpWidget(const MyApp());
    final query = sampleItems.last.name.toUpperCase();

    await tester.enterText(find.byType(TextField), query);
    await tester.pump();

    final names = tester.widgetList<ItemCard>(find.byType(ItemCard)).map((card) => card.item.name);
    expect(names, contains(sampleItems.last.name));
    expect(names.every((name) => name.toUpperCase().contains(query)), isTrue);
  });

  testWidgets('sin resultados no hay tarjetas ni errores', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField), 'zzz-no-existe');
    await tester.pump();

    expect(find.byType(ItemCard), findsNothing);
  });
}
