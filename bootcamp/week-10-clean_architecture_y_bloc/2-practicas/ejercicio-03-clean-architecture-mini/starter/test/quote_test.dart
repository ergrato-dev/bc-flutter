// Falla hasta que completes todos los pasos.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ejercicio_03_clean_architecture_mini/main.dart' as app;

void main() {
  testWidgets('las tres capas quedan conectadas', (tester) async {
    // runAsync: la petición de Dio necesita el reloj real, no el simulado de los tests.
    await tester.runAsync(() async {
      app.main();
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await Future<void>.delayed(const Duration(milliseconds: 500));
      await tester.pump();
      // En los tests Flutter responde 400 a toda petición: el error cruza data, domain y presentation.
      expect(find.text('No se pudo cargar la frase'), findsOneWidget);

      // El botón vuelve a pedir la frase.
      await tester.tap(find.byIcon(Icons.refresh));
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await Future<void>.delayed(const Duration(milliseconds: 500));
    });
  });
}
