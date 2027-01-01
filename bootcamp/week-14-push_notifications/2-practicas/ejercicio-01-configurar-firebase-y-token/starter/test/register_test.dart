// Este test pasa cuando completas los pasos. No necesita tu proyecto de Firebase: responde en lugar del
// lado nativo.

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ejercicio_01_configurar_firebase_y_token/main.dart';

void main() {
  const channel = MethodChannel('plugins.flutter.io/firebase_messaging');
  final messenger = TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  late int authorization;

  /// Simula una llamada del lado nativo hacia Dart.
  Future<void> fromNative(String method, Object arguments) => messenger.handlePlatformMessage(
        channel.name,
        channel.codec.encodeMethodCall(MethodCall(method, arguments)),
        (_) {},
      );

  setUpAll(() async {
    setupFirebaseCoreMocks();
    await Firebase.initializeApp();
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'Messaging#register') await fromNative('Messaging#onRegistered', 'fid-de-prueba');
      return call.method == 'Messaging#requestPermission' ? {'authorizationStatus': authorization} : null;
    });
  });

  Future<void> pressRegister(WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Registrar dispositivo'));
    await tester.pumpAndSettle();
  }

  testWidgets('con permiso, registra el dispositivo y muestra el FID', (tester) async {
    authorization = 1;
    await pressRegister(tester);
    expect(find.text('fid-de-prueba'), findsOneWidget);
  });

  testWidgets('sin permiso, lo explica y no registra', (tester) async {
    authorization = 0;
    await pressRegister(tester);
    expect(find.text('Permiso de notificaciones denegado'), findsOneWidget);
  });
}
