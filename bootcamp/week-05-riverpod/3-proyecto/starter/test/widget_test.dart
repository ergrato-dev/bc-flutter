// Estos tests fallan hasta que completes los TODOs. No los modifiques: sirven para cualquier dominio.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:domain_riverpod_app/main.dart';
import 'package:domain_riverpod_app/models/item.dart';
import 'package:domain_riverpod_app/providers/items_provider.dart';
import 'package:domain_riverpod_app/router/app_router.dart';
import 'package:domain_riverpod_app/widgets/item_card.dart';

/// Monta la app, espera la carga simulada y devuelve los elementos que entrega `itemsProvider`.
Future<List<Item>> pumpApp(WidgetTester tester) async {
  await tester.pumpWidget(const MyApp());
  await tester.pumpAndSettle();
  final context = tester.element(find.byType(NavigationBar));
  return ProviderScope.containerOf(context).read(itemsProvider).requireValue;
}

void main() {
  // El router es global: cada test vuelve a la ruta inicial.
  setUp(() => appRouter.go('/'));

  testWidgets('lista los elementos y filtra por nombre', (tester) async {
    final items = await pumpApp(tester);
    expect(items.length, greaterThanOrEqualTo(4));
    expect(find.widgetWithText(ItemCard, items.first.name), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzz-no-existe');
    await tester.pumpAndSettle();
    expect(find.byType(ItemCard), findsNothing);
  });

  testWidgets('al tocar un elemento abre su detalle sin barra inferior', (tester) async {
    final items = await pumpApp(tester);
    await tester.tap(find.byType(ItemCard).first);
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, items.first.name), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('un deep link encuentra el elemento solo con el id', (tester) async {
    final items = await pumpApp(tester);
    appRouter.go('/items/${items.last.id}');
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, items.last.name), findsOneWidget);
  });

  testWidgets('la pestaña "Acerca de" describe tu dominio', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byIcon(Icons.info));
    await tester.pumpAndSettle();

    expect(find.textContaining('reemplaza este texto'), findsNothing);
  });

  testWidgets('marcar favorito en el detalle actualiza el contador de la lista', (tester) async {
    final items = await pumpApp(tester);
    await tester.tap(find.text(items.first.name));
    await tester.pumpAndSettle();

    await tester.tap(find.descendant(of: find.byType(AppBar), matching: find.byIcon(Icons.favorite_border)));
    await tester.pumpAndSettle();
    appRouter.pop();
    await tester.pumpAndSettle();

    expect(find.widgetWithText(Chip, '1'), findsOneWidget);
  });
}
