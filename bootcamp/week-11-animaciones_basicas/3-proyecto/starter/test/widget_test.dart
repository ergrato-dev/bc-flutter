// Estos tests fallan hasta que completes los TODOs. No los modifiques: sirven para cualquier dominio.
//
// Usan el árbol real de initDependencies(): solo se reemplazan las dos fuentes de datos remotas, y
// Hive, SharedPreferences y flutter_secure_storage trabajan en memoria.
import 'dart:typed_data';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:domain_animations_app/app/app_router.dart';
import 'package:domain_animations_app/core/di/injection_container.dart';
import 'package:domain_animations_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:domain_animations_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:domain_animations_app/features/items/data/datasources/items_remote_data_source.dart';
import 'package:domain_animations_app/features/items/data/models/item_model.dart';
import 'package:domain_animations_app/features/items/presentation/screens/detail_screen.dart';
import 'package:domain_animations_app/features/items/presentation/screens/home_screen.dart';
import 'package:domain_animations_app/features/items/presentation/widgets/item_card.dart';
import 'package:domain_animations_app/main.dart';

class FakeItemsRemote implements ItemsRemoteDataSource {
  bool fails = false;

  @override
  Future<List<ItemModel>> fetchItems() async {
    if (fails) throw Exception('Sin conexión a internet');
    return [
      ItemModel.fromJson(const {'userId': 1, 'id': 1, 'title': 'Primero', 'body': 'Descripción 1'}),
      ItemModel.fromJson(const {'userId': 1, 'id': 2, 'title': 'Segundo', 'body': 'Descripción 2'}),
    ];
  }

  @override
  Future<void> createItem(ItemModel item) async {
    if (fails) throw Exception('Sin conexión a internet');
  }
}

/// Acepta cualquier usuario con la contraseña 'correcta'.
class FakeAuthRemote implements AuthRemoteDataSource {
  @override
  Future<String> login(String username, String password) async {
    if (password != 'correcta') throw Exception('Usuario o contraseña incorrectos');
    return 'token-falso';
  }
}

void main() {
  late FakeItemsRemote remote;
  late Box<dynamic> box;

  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({'auth_token': 'token-falso'});
    SharedPreferences.setMockInitialValues({});
    box = await Hive.openBox<dynamic>('items_cache', bytes: Uint8List(0));
    await box.clear();
    await getIt.reset();
    await initDependencies(itemsBox: box, prefs: await SharedPreferences.getInstance());

    remote = FakeItemsRemote();
    getIt.allowReassignment = true;
    getIt.registerSingleton<ItemsRemoteDataSource>(remote);
    getIt.registerSingleton<AuthRemoteDataSource>(FakeAuthRemote());
  });

  Future<void> openApp(WidgetTester tester) async {
    await tester.pumpWidget(MyApp(router: buildAppRouter(getIt<AuthCubit>())));
    await tester.pumpAndSettle();
  }

  Finder inside(Type parent, Type child) =>
      find.descendant(of: find.byType(parent), matching: find.byType(child));

  testWidgets('cada tarjeta tiene su Hero y el detalle usa el mismo tag', (tester) async {
    await openApp(tester);
    final tags = tester.widgetList<Hero>(inside(ItemCard, Hero)).map((hero) => hero.tag).toList();
    expect(tags, hasLength(2));
    expect(tags.toSet(), hasLength(2), reason: 'cada elemento necesita su propio tag');

    await tester.tap(find.text('Primero'));
    await tester.pumpAndSettle();
    expect(tester.widget<Hero>(inside(DetailScreen, Hero)).tag, tags.first);
  });

  testWidgets('el fondo del favorito cambia con un AnimatedContainer', (tester) async {
    await openApp(tester);
    // El más cercano al botón: CircleAvatar también usa un AnimatedContainer por dentro.
    final background = find
        .ancestor(of: inside(ItemCard, IconButton).first, matching: find.byType(AnimatedContainer))
        .first;
    final before = tester.widget<AnimatedContainer>(background).decoration;

    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pumpAndSettle();
    expect(tester.widget<AnimatedContainer>(background).decoration, isNot(before));
  });

  testWidgets('AnimatedSwitcher distingue error y lista, y no se anima al buscar', (tester) async {
    remote.fails = true;
    await openApp(tester);
    Key? currentKey() =>
        tester.widget<AnimatedSwitcher>(inside(HomeScreen, AnimatedSwitcher).first).child!.key;

    final errorKey = currentKey();
    expect(errorKey, isNotNull);

    remote.fails = false;
    await tester.tap(find.text('Reintentar'));
    await tester.pumpAndSettle();
    final loadedKey = currentKey();
    expect(loadedKey, isNotNull);
    expect(loadedKey, isNot(errorKey));

    await tester.enterText(find.byType(TextField), 'Seg');
    await tester.pumpAndSettle();
    expect(find.text('Primero'), findsNothing);
    expect(currentKey(), loadedKey);
  });
}
