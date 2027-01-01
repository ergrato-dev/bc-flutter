// Este test pasa cuando completas los pasos. No necesita tu proyecto de Firebase: responde en lugar del
// lado nativo.

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ejercicio_03_deep_link_notificacion/main.dart';

void main() {
  const channel = MethodChannel('plugins.flutter.io/firebase_messaging');
  final messenger = TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;

  Map<String, Object> message(String id) => {
        'data': {'type': 'item_detail', 'itemId': id},
      };

  /// Simula una llamada del lado nativo hacia Dart.
  Future<void> fromNative(String method, Object arguments) => messenger.handlePlatformMessage(
        channel.name,
        channel.codec.encodeMethodCall(MethodCall(method, arguments)),
        (_) {},
      );

  Map<String, Object>? initialMessage;

  setUpAll(() async {
    setupFirebaseCoreMocks();
    await Firebase.initializeApp();
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => call.method == 'Messaging#getInitialMessage' ? initialMessage : null,
    );
  });

  testWidgets('el botón simula el toque', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Simular notificación'));
    await tester.pumpAndSettle();
    expect(find.text('Elemento #42'), findsOneWidget);
    router.go('/');
  });

  testWidgets('abre el elemento desde terminated y desde background', (tester) async {
    initialMessage = message('7');
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('Elemento #7'), findsOneWidget);
    expect(router.canPop(), isTrue);

    await fromNative('Messaging#onMessageOpenedApp', message('8'));
    await tester.pumpAndSettle();
    expect(find.text('Elemento #8'), findsOneWidget);
  });
}
