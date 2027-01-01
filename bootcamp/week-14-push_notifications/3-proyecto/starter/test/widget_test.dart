// Estos tests fallan hasta que completes los TODOs. No los modifiques: sirven para cualquier dominio.
//
// Usan el árbol real de initDependencies(): solo se reemplazan las dos fuentes de datos remotas, y
// Hive, SharedPreferences y flutter_secure_storage trabajan en memoria.
// Firebase y las notificaciones locales también se simulan: no necesitas tu proyecto de Firebase para correrlos.

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:domain_push_notifications_app/app/app_router.dart';
import 'package:domain_push_notifications_app/core/di/injection_container.dart';
import 'package:domain_push_notifications_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:domain_push_notifications_app/features/items/data/datasources/items_remote_data_source.dart';
import 'package:domain_push_notifications_app/features/items/data/models/item_model.dart';
import 'package:domain_push_notifications_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:domain_push_notifications_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:domain_push_notifications_app/features/notifications/domain/repositories/notification_repository.dart';
import 'package:domain_push_notifications_app/main.dart';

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
  const channel = MethodChannel('plugins.flutter.io/firebase_messaging');
  const localChannel = MethodChannel('dexterous.com/flutter/local_notifications');
  final messenger = TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;

  late List<String> calls;
  late List<MethodCall> shown;
  late int authorization;
  Map<String, Object>? initialMessage;

  /// Un mensaje que apunta a un elemento, como lo entrega el lado nativo.
  Map<String, Object> message(String itemId) => {
        'notification': {'title': 'Novedad', 'body': 'Toca para verla'},
        'data': {'type': 'item_detail', 'itemId': itemId},
      };

  /// Simula una llamada del lado nativo hacia Dart.
  Future<void> fromNative(MethodChannel channel, String method, Object arguments) =>
      messenger.handlePlatformMessage(
        channel.name,
        channel.codec.encodeMethodCall(MethodCall(method, arguments)),
        (_) {},
      );

  /// Espera a que los streams entreguen lo que llegó del lado nativo.
  Future<void> foreground(Map<String, Object> message) async {
    await fromNative(channel, 'Messaging#onMessage', message);
    await pumpEventQueue();
  }

  setUpAll(() async {
    setupFirebaseCoreMocks();
    await Firebase.initializeApp();
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return switch (call.method) {
        'Messaging#requestPermission' => {'authorizationStatus': authorization},
        'Messaging#getInitialMessage' => initialMessage,
        _ => null,
      };
    });
    messenger.setMockMethodCallHandler(localChannel, (call) async {
      calls.add(call.method);
      if (call.method == 'show') shown.add(call);
      return call.method == 'initialize' ? true : null;
    });
  });

  setUp(() async {
    calls = [];
    shown = [];
    authorization = 1;
    initialMessage = null;
    FlutterSecureStorage.setMockInitialValues({'auth_token': 'token-falso'});
    SharedPreferences.setMockInitialValues({});
    final box = await Hive.openBox<dynamic>('items_cache', bytes: Uint8List(0));
    await box.clear();
    await getIt.reset();
    await initDependencies(itemsBox: box, prefs: await SharedPreferences.getInstance());

    getIt.allowReassignment = true;
    getIt.registerSingleton<ItemsRemoteDataSource>(FakeItemsRemote());
    getIt.registerSingleton<AuthRemoteDataSource>(FakeAuthRemote());
  });

  test('registra el dispositivo solo si el usuario da permiso', () async {
    final notifications = getIt<NotificationRepository>();
    expect(await notifications.ensurePermission(), isTrue);
    expect(calls, ['Messaging#requestPermission', 'Messaging#register']);

    authorization = 0;
    calls.clear();
    expect(await notifications.ensurePermission(), isFalse);
    expect(calls, ['Messaging#requestPermission']);
  });

  test('un mensaje en foreground muestra una notificación en un canal que existe', () async {
    await getIt<NotificationRepository>().initialize();
    expect(calls, containsAllInOrder(['initialize', 'createNotificationChannel']));

    await foreground(message('2'));
    expect(shown, isNotEmpty);
    expect(shown.last.arguments['title'], 'Novedad');
    expect(shown.last.arguments['payload'], '/items/2');
  });

  test('un mensaje solo con data no muestra nada', () async {
    await getIt<NotificationRepository>().initialize();
    await foreground({
      'data': {'type': 'item_detail', 'itemId': '2'},
    });
    await foreground(message('1'));
    expect(shown.map((call) => call.arguments['payload']).toSet(), {'/items/1'});
  });

  test('emite la ruta al tocar la notificación local o una en background', () async {
    final notifications = getIt<NotificationRepository>();
    await notifications.initialize();
    await fromNative(localChannel, 'didReceiveNotificationResponse', {
      'notificationId': 1,
      'payload': '/items/1',
      'notificationResponseType': 0,
    });
    await fromNative(channel, 'Messaging#onMessageOpenedApp', message('2'));
    expect(
      await notifications.onNotificationRoute.take(2).toList().timeout(const Duration(seconds: 1)),
      ['/items/1', '/items/2'],
    );
  });

  testWidgets('la notificación que arranca la app abre su elemento cuando ya hay sesión', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    addTearDown(tester.view.reset);
    initialMessage = message('2');
    final notifications = getIt<NotificationRepository>();
    await notifications.initialize();

    final authCubit = getIt<AuthCubit>();
    final router = buildAppRouter(authCubit);
    final subscription = openNotificationRoutes(router, notifications.onNotificationRoute);
    addTearDown(subscription.cancel);
    expect(authCubit.state, isA<AuthUnknown>());

    await tester.pumpWidget(MyApp(router: router));
    await tester.pumpAndSettle();
    expect(router.state.uri.path, '/items/2');
    expect(router.canPop(), isTrue, reason: 'volver atrás debe llevar a la lista');
  });
}
