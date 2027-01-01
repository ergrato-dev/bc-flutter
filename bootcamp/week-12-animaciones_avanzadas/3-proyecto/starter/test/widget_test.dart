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

import 'package:domain_advanced_animations_app/app/app_router.dart';
import 'package:domain_advanced_animations_app/core/di/injection_container.dart';
import 'package:domain_advanced_animations_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:domain_advanced_animations_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:domain_advanced_animations_app/features/items/data/datasources/items_remote_data_source.dart';
import 'package:domain_advanced_animations_app/features/items/data/models/item_model.dart';
import 'package:domain_advanced_animations_app/features/items/presentation/widgets/item_card.dart';
import 'package:domain_advanced_animations_app/main.dart';
import 'package:domain_advanced_animations_app/shared/widgets/loading_ring.dart';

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

  testWidgets('LoadingRing gira solo y libera su controller', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Center(child: LoadingRing())));
    final ring = tester.widget<CustomPaint>(
      find.descendant(of: find.byType(LoadingRing), matching: find.byType(CustomPaint)),
    );
    var repaints = 0;
    ring.painter!.addListener(() => repaints++);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
    expect(repaints, greaterThan(0), reason: 'el painter no escucha la animación (super.repaint)');

    // Si falta el dispose(), Flutter lanza un error al quitar el widget.
    await tester.pumpWidget(const SizedBox());
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('el favorito crece al tocarlo y vuelve a su tamaño', (tester) async {
    await tester.pumpWidget(MyApp(router: buildAppRouter(getIt<AuthCubit>())));
    await tester.pumpAndSettle();
    final button = find.descendant(of: find.byType(ItemCard), matching: find.byType(IconButton)).first;
    double scale() => tester
        .widget<ScaleTransition>(
          find.descendant(
            of: find.byType(ItemCard),
            matching: find.ancestor(of: button, matching: find.byType(ScaleTransition)),
          ),
        )
        .scale
        .value;
    expect(scale(), 1);

    await tester.tap(button);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
    expect(scale(), greaterThan(1));

    await tester.pumpAndSettle();
    expect(scale(), closeTo(1, 0.001));
  });
}
