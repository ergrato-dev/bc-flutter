// Este test pasa cuando completas los pasos. No necesita tu proyecto de Firebase: responde en lugar del
// lado nativo.

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ejercicio_02_notificacion_local_foreground/main.dart';

void main() {
  const channel = MethodChannel('plugins.flutter.io/firebase_messaging');
  const localChannel = MethodChannel('dexterous.com/flutter/local_notifications');
  final messenger = TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  final localCalls = <MethodCall>[];

  /// Simula una llamada del lado nativo hacia Dart.
  Future<void> fromNative(String method, Object arguments) => messenger.handlePlatformMessage(
        channel.name,
        channel.codec.encodeMethodCall(MethodCall(method, arguments)),
        (_) {},
      );

  testWidgets('un mensaje en foreground muestra una notificación local', (tester) async {
    setupFirebaseCoreMocks();
    await Firebase.initializeApp();
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => call.method == 'Messaging#requestPermission' ? {'authorizationStatus': 1} : null,
    );
    messenger.setMockMethodCallHandler(localChannel, (call) async {
      localCalls.add(call);
      return call.method == 'initialize' ? true : null;
    });

    await setUpNotifications();
    await tester.pumpWidget(const MyApp());
    await fromNative('Messaging#onMessage', {
      'notification': {'title': 'Pedido listo', 'body': 'Pasa a recogerlo'},
    });
    await tester.pump();

    expect(localCalls.map((call) => call.method), ['initialize', 'createNotificationChannel', 'show']);
    expect(localCalls.last.arguments['title'], 'Pedido listo');
    expect(localCalls.last.arguments['platformSpecifics']['channelId'], 'high_importance_channel');
  });
}
