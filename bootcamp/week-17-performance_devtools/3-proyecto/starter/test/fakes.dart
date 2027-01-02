// Fuentes de datos remotas falsas: ningún test sale a la red. No lo modifiques.

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:domain_performance_app/core/di/injection_container.dart';
import 'package:domain_performance_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:domain_performance_app/features/items/data/datasources/items_remote_data_source.dart';
import 'package:domain_performance_app/features/items/data/models/item_model.dart';
import 'package:domain_performance_app/features/notifications/domain/repositories/notification_repository.dart';

class FakeItemsRemote implements ItemsRemoteDataSource {
  bool fails = false;
  Duration delay = Duration.zero;

  @override
  Future<List<ItemModel>> fetchItems() async {
    if (delay > Duration.zero) await Future<void>.delayed(delay);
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

/// Sin Firebase: solo guarda silencio.
class FakeNotifications implements NotificationRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => switch (invocation.memberName) {
        #ensurePermission => Future<bool>.value(false),
        #onNotificationRoute => const Stream<String>.empty(),
        _ => Future<void>.value(),
      };
}

/// El árbol real de initDependencies() con almacenamiento en memoria.
Future<FakeItemsRemote> setUpDependencies({required bool loggedIn}) async {
  FlutterSecureStorage.setMockInitialValues({if (loggedIn) 'auth_token': 'token-falso'});
  SharedPreferences.setMockInitialValues({});
  final box = await Hive.openBox<dynamic>('items_cache', bytes: Uint8List(0));
  await box.clear();
  await getIt.reset();
  await initDependencies(itemsBox: box, prefs: await SharedPreferences.getInstance());

  final items = FakeItemsRemote();
  getIt.allowReassignment = true;
  getIt.registerSingleton<ItemsRemoteDataSource>(items);
  getIt.registerSingleton<AuthRemoteDataSource>(FakeAuthRemote());
  return items;
}
