// Tests de la semana: fallan hasta completar los TODO. No los modifiques.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:domain_adaptive_app/app/app_router.dart';
import 'package:domain_adaptive_app/core/di/injection_container.dart';
import 'package:domain_adaptive_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:domain_adaptive_app/features/items/presentation/widgets/item_card.dart';
import 'package:domain_adaptive_app/features/notifications/domain/repositories/notification_repository.dart';
import 'package:domain_adaptive_app/main.dart';
import 'package:domain_adaptive_app/shared/widgets/loading_ring.dart';

import 'fakes.dart';

const phone = Size(360, 740);
const tablet = Size(1100, 800);

/// Textos en español con los que empieza el proyecto.
final spanish = RegExp(
  'Iniciar sesión|Usuario|Contraseña|credenciales|Lista|Acerca de|Buscar|Cerrar|Nuevo elemento|'
  r'Nombre|Descripción(?! \d)|Crear|Tomar foto|galería|Reintentar|conexión|obligatori|caracteres|favorito',
);

Map<String, dynamic> readArb(String language) =>
    jsonDecode(File('lib/l10n/app_$language.arb').readAsStringSync()) as Map<String, dynamic>;

Set<String> messageKeys(String language) =>
    readArb(language).keys.where((key) => !key.startsWith('@')).toSet();

void main() {
  late GoRouter router;

  Future<FakeItemsRemote> pumpApp(
    WidgetTester tester, {
    bool loggedIn = true,
    Size size = phone,
    String language = 'es',
    double textScale = 1,
    bool offline = false,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    tester.platformDispatcher.localesTestValue = [Locale(language)];
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);

    final items = await setUpDependencies(loggedIn: loggedIn);
    getIt.registerSingleton<NotificationRepository>(FakeNotifications());
    items.fails = offline;
    router = buildAppRouter(getIt<AuthCubit>());
    await tester.pumpWidget(MyApp(router: router));
    await tester.pumpAndSettle();
    return items;
  }

  group('idiomas', () {
    test('los dos .arb tienen las mismas claves y ningún texto repetido sin traducir', () {
      expect(messageKeys('es').length, greaterThan(20), reason: 'faltan textos por llevar a los .arb');
      expect(messageKeys('en'), messageKeys('es'));
      final es = readArb('es');
      final en = readArb('en');
      final same = messageKeys('es').where((key) => es[key] == en[key]);
      expect(same.length, lessThan(4), reason: 'sin traducir: $same');
    });

    testWidgets('el login no mezcla idiomas', (tester) async {
      await pumpApp(tester, loggedIn: false, language: 'en');
      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();
      expect(find.textContaining(spanish), findsNothing);
      expect(find.bySemanticsLabel(spanish), findsNothing);
    });

    testWidgets('la lista, el detalle y el formulario no mezclan idiomas', (tester) async {
      await pumpApp(tester, language: 'en');
      for (final route in ['/', '/items/new', '/items/1']) {
        if (route != '/') router.push(route);
        await tester.pumpAndSettle();
        expect(find.textContaining(spanish), findsNothing, reason: route);
        expect(find.bySemanticsLabel(spanish), findsNothing, reason: route);
        if (route == '/items/new') {
          await tester.tap(find.byType(ElevatedButton));
          await tester.pumpAndSettle();
          expect(find.textContaining(spanish), findsNothing, reason: 'validación');
        }
      }
    });

    testWidgets('el error de red se muestra en el idioma del usuario', (tester) async {
      await pumpApp(tester, language: 'en', offline: true);
      expect(find.byType(ElevatedButton), findsOneWidget);
      expect(find.textContaining(spanish), findsNothing);
    });
  });

  group('adaptativo', () {
    testWidgets('teléfono: barra inferior y una columna', (tester) async {
      await pumpApp(tester);
      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
      final cards = find.byType(ItemCard);
      expect(tester.getTopLeft(cards.at(1)).dy, greaterThan(tester.getTopLeft(cards.at(0)).dy));
    });

    testWidgets('tableta: navegación lateral que funciona y varias columnas', (tester) async {
      await pumpApp(tester, size: tablet);
      expect(find.byType(NavigationBar), findsNothing);
      final cards = find.byType(ItemCard);
      expect(tester.getTopLeft(cards.at(1)).dy, tester.getTopLeft(cards.at(0)).dy);

      final rail = find.byType(NavigationRail);
      await tester.tap(find.descendant(of: rail, matching: find.byIcon(Icons.info)));
      await tester.pumpAndSettle();
      expect(router.state.uri.path, '/about');
      expect(tester.widget<NavigationRail>(rail).selectedIndex, 1);
    });
  });

  group('accesibilidad', () {
    for (final (name, loggedIn, route) in [
      ('login', false, null),
      ('lista', true, null),
      ('detalle', true, '/items/1'),
      ('formulario', true, '/items/new'),
    ]) {
      testWidgets('$name: nombres, áreas táctiles y contraste', (tester) async {
        final handle = tester.ensureSemantics();
        await pumpApp(tester, loggedIn: loggedIn);
        if (route != null) router.push(route);
        await tester.pumpAndSettle();
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        handle.dispose();
      });

      testWidgets('$name: letra al 200 % en un teléfono horizontal sin desbordarse', (tester) async {
        await pumpApp(tester, loggedIn: loggedIn, textScale: 2, size: const Size(560, 320));
        if (route != null) router.push(route);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('el contador de favoritos dice qué cuenta', (tester) async {
      await pumpApp(tester);
      expect(find.bySemanticsLabel(RegExp(r'^\d+$')), findsNothing);
    });

    testWidgets('la carga tiene nombre y el error se anuncia', (tester) async {
      final items = await pumpApp(tester, offline: true);
      final live = find.byWidgetPredicate((w) => w is Semantics && w.properties.liveRegion == true);
      expect(live, findsWidgets);

      items.delay = const Duration(seconds: 2);
      await tester.tap(find.byType(ElevatedButton));
      await tester.pump(const Duration(seconds: 1));
      final labels = find.descendant(
        of: find.byType(LoadingRing),
        matching: find.byWidgetPredicate((w) => w is Semantics && (w.properties.label ?? '').isNotEmpty),
      );
      expect(labels, findsWidgets);
      await tester.pumpAndSettle();
    });
  });
}
