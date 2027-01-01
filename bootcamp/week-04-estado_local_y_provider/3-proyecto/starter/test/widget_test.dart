// Estos tests fallan hasta que completes los TODOs. No los modifiques: sirven para cualquier dominio.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:domain_favorites_app/data/sample_items.dart';
import 'package:domain_favorites_app/main.dart';
import 'package:domain_favorites_app/router/app_router.dart';
import 'package:domain_favorites_app/widgets/item_card.dart';

void main() {
  // El router es global: cada test vuelve a la ruta inicial.
  setUp(() => appRouter.go('/'));

  testWidgets('lista los elementos y filtra por nombre', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(sampleItems.length, greaterThanOrEqualTo(4));
    expect(find.widgetWithText(ItemCard, sampleItems.first.name), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzz-no-existe');
    await tester.pumpAndSettle();
    expect(find.byType(ItemCard), findsNothing);
  });

  testWidgets('al tocar un elemento abre su detalle sin barra inferior', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ItemCard).first);
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, sampleItems.first.name), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('un deep link encuentra el elemento solo con el id', (tester) async {
    await tester.pumpWidget(const MyApp());
    appRouter.go('/items/${sampleItems.last.id}');
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, sampleItems.last.name), findsOneWidget);
  });

  testWidgets('la pestaña "Acerca de" describe tu dominio', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.info));
    await tester.pumpAndSettle();

    expect(find.textContaining('reemplaza este texto'), findsNothing);
  });

  testWidgets('marcar favorito en el detalle actualiza el contador de la lista', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text(sampleItems.first.name));
    await tester.pumpAndSettle();

    await tester.tap(find.descendant(of: find.byType(AppBar), matching: find.byIcon(Icons.favorite_border)));
    await tester.pumpAndSettle();
    appRouter.pop();
    await tester.pumpAndSettle();

    expect(find.widgetWithText(Chip, '1'), findsOneWidget);
  });
}
