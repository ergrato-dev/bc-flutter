// Falla hasta que completes todos los pasos.
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ejercicio_02_flutter_secure_storage/main.dart';

void main() {
  testWidgets('lee el valor guardado, lo reemplaza y lo borra', (tester) async {
    // Simula el Keychain/Keystore: en un test no hay plataforma nativa.
    FlutterSecureStorage.setMockInitialValues({'demo_token': 'anterior'});
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('anterior'), findsOneWidget);

    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(find.textContaining('token-de-ejemplo'), findsOneWidget);

    await tester.tap(find.text('Borrar'));
    await tester.pumpAndSettle();
    expect(find.text('(nada guardado)'), findsOneWidget);
  });
}
