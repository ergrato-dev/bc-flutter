// Falla hasta que completes todos los pasos.
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ejercicio_02_geolocator_ubicacion/main.dart';

void main() {
  // No hay GPS en un test: se responde en lugar del lado nativo.
  // Códigos de geolocator: 0 = denied, 1 = deniedForever, 2 = whileInUse.
  Future<void> locate(WidgetTester tester, {required int permission, bool enabled = true}) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('flutter.baseflow.com/geolocator'),
      (call) async {
        return switch (call.method) {
          'checkPermission' => 0,
          'requestPermission' => permission,
          'isLocationServiceEnabled' => enabled,
          'getCurrentPosition' => {'latitude': 4.61, 'longitude': -74.08},
          _ => null,
        };
      },
    );
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Obtener ubicación'));
    await tester.pumpAndSettle();
  }

  testWidgets('con permiso y servicio activo muestra la posición', (tester) async {
    await locate(tester, permission: 2);
    expect(find.text('lat: 4.61, lng: -74.08'), findsOneWidget);
  });

  testWidgets('sin permiso no consulta la posición', (tester) async {
    await locate(tester, permission: 1);
    expect(find.text('Permiso de ubicación denegado'), findsOneWidget);
  });

  testWidgets('avisa si la ubicación del dispositivo está apagada', (tester) async {
    await locate(tester, permission: 2, enabled: false);
    expect(find.text('Activa la ubicación del dispositivo'), findsOneWidget);
  });
}
