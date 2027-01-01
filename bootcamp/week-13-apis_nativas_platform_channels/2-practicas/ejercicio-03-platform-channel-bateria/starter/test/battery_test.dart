// Falla hasta que completes todos los pasos.
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ejercicio_03_platform_channel_bateria/main.dart';

void main() {
  // El test hace de lado nativo: responde en lugar de MainActivity.kt.
  const channel = MethodChannel('com.bcflutter.week13/battery');

  Future<void> askLevel(WidgetTester tester, Future<Object?> Function(MethodCall) native) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, native);
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Obtener nivel de batería'));
    await tester.pumpAndSettle();
  }

  testWidgets('muestra el nivel que responde el lado nativo', (tester) async {
    await askLevel(tester, (call) async => call.method == 'getBatteryLevel' ? 87 : null);
    expect(find.text('Batería: 87%'), findsOneWidget);
  });

  testWidgets('distingue un error nativo de un canal sin handler', (tester) async {
    await askLevel(tester, (call) async => throw PlatformException(code: 'UNAVAILABLE'));
    expect(find.text('Error nativo: UNAVAILABLE'), findsOneWidget);

    // Lo mismo que recibe Dart cuando nadie registró ese canal.
    await askLevel(tester, (call) async => throw MissingPluginException());
    expect(find.textContaining('Canal sin handler'), findsOneWidget);
  });
}
