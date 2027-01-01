/// Ejercicio 04 — Recorrido completo de la app en un dispositivo.
library;

import 'package:integration_test/integration_test.dart';
// ============================================
// PASO 3: importar la app y recorrerla como un usuario
// ============================================
// Descomenta las siguientes líneas:
// import 'package:ejercicio_04_golden_e_integracion/main.dart' as app;
// import 'package:flutter_test/flutter_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // PASO 3: el recorrido
  // Descomenta las siguientes líneas:
  // testWidgets('completar todas las tareas felicita al usuario', (tester) async {
  //   app.main();
  //   await tester.pumpAndSettle();
  //   expect(find.text('0 de 2'), findsOneWidget);
  //
  //   await tester.tap(find.text('Comprar pan'));
  //   await tester.pumpAndSettle();
  //   expect(find.text('1 de 2'), findsOneWidget);
  //
  //   await tester.tap(find.text('Pagar la luz'));
  //   await tester.pumpAndSettle();
  //   expect(find.text('¡Todo listo!'), findsOneWidget);
  // });
}
