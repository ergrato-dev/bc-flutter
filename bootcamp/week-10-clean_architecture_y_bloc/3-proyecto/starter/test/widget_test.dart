// Estos tests fallan hasta que completes los TODOs. No los modifiques: sirven para cualquier dominio.
//
// Usan el árbol real de initDependencies(): solo se reemplazan las dos fuentes de datos remotas, y
// Hive, SharedPreferences y flutter_secure_storage trabajan en memoria.
import 'dart:typed_data';

import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:domain_clean_app/app/app_router.dart';
import 'package:domain_clean_app/core/di/injection_container.dart';
import 'package:domain_clean_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:domain_clean_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:domain_clean_app/features/auth/presentation/screens/login_screen.dart';
import 'package:domain_clean_app/features/items/data/datasources/items_remote_data_source.dart';
import 'package:domain_clean_app/features/items/data/models/item_model.dart';
import 'package:domain_clean_app/features/items/presentation/cubit/create_item_cubit.dart';
import 'package:domain_clean_app/features/items/presentation/cubit/create_item_state.dart';
import 'package:domain_clean_app/features/items/presentation/cubit/items_cubit.dart';
import 'package:domain_clean_app/features/items/presentation/cubit/items_state.dart';
import 'package:domain_clean_app/main.dart';

class FakeItemsRemote implements ItemsRemoteDataSource {
  bool fails = false;

  @override
  Future<List<ItemModel>> fetchItems() async {
    if (fails) throw Exception('Sin conexión a internet');
    return [
      ItemModel.fromJson(const {'userId': 1, 'id': 1, 'title': 'Primero', 'body': 'Descripción 1'}),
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
  final item = ItemModel.fromJson(const {'userId': 1, 'id': 2, 'title': 'Nuevo', 'body': 'Descripción 2'});

  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({});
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

  test('ItemsCubit carga los elementos y usa el cache si falla la red', () async {
    final cubit = getIt<ItemsCubit>();
    final states = expectLater(
      cubit.stream,
      emitsInOrder([isA<ItemsLoading>(), isA<ItemsLoaded>(), isA<ItemsLoading>(), isA<ItemsLoaded>()]),
    );
    await cubit.fetchItems();
    remote.fails = true;
    await cubit.fetchItems();
    await states;
  }, timeout: const Timeout(Duration(seconds: 10)));

  test('ItemsCubit emite el error si falla la red y no hay cache', () async {
    remote.fails = true;
    final cubit = getIt<ItemsCubit>();
    await cubit.fetchItems();
    expect(cubit.state, isA<ItemsError>());
  });

  test('CreateItemCubit distingue éxito de fallo', () async {
    final cubit = getIt<CreateItemCubit>();
    await cubit.submit(item);
    expect(cubit.state, isA<CreateItemSuccess>());
    remote.fails = true;
    await cubit.submit(item);
    expect(cubit.state, isA<CreateItemFailure>());
  });

  testWidgets('login, favorito y logout, sin dejar datos del usuario anterior', (tester) async {
    await tester.pumpWidget(MyApp(router: buildAppRouter(getIt<AuthCubit>())));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);

    Future<void> login(String password) async {
      final fields = find.byType(FormBuilderTextField);
      await tester.enterText(fields.first, 'emilys');
      await tester.enterText(fields.last, password);
      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();
    }

    await login('incorrecta');
    expect(find.textContaining('Usuario o contraseña incorrectos'), findsOneWidget);

    await login('correcta');
    expect(find.text('Primero'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.logout));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(await const FlutterSecureStorage().readAll(), isEmpty);
    expect(box.isEmpty, isTrue);

    await login('correcta');
    expect(find.text('0'), findsOneWidget);
  });
}
