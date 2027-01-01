// Falla hasta que completes todos los pasos.
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ejercicio_01_permission_handler_camara/main.dart';

void main() {
  // No hay cámara en un test: se responde en lugar del lado nativo.
  // Códigos de permission_handler: 0 = denied, 4 = permanentlyDenied.
  testWidgets('consulta, pide y ofrece Ajustes cuando la denegación es permanente', (tester) async {
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('flutter.baseflow.com/permissions/methods'),
      (call) async {
        calls.add(call.method);
        return switch (call.method) {
          'checkPermissionStatus' => 0,
          'requestPermissions' => {for (final permission in call.arguments as List) permission: 4},
          _ => true,
        };
      },
    );
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Verificar estado'));
    await tester.pumpAndSettle();
    expect(calls, ['checkPermissionStatus'], reason: 'verificar no debe mostrar el diálogo');
    expect(find.text('Abrir Ajustes'), findsNothing);

    await tester.tap(find.text('Solicitar permiso'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Abrir Ajustes'));
    await tester.pumpAndSettle();
    expect(calls, ['checkPermissionStatus', 'requestPermissions', 'openAppSettings']);
  });
}
