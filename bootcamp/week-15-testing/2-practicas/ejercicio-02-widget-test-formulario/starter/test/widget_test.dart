/// Ejercicio 02 — Widget Test de un Formulario. Completa los pasos en orden.
library;

import 'package:flutter_test/flutter_test.dart';
// ============================================
// PASO 1: importar la pantalla y comprobar el estado inicial
// ============================================
// Descomenta las siguientes líneas:
// import 'package:ejercicio_02_widget_test_formulario/main.dart';
// import 'package:material_ui/material_ui.dart';

void main() {
  group('FormScreen', () {
    // PASO 1: estado inicial
    // Descomenta las siguientes líneas:
    // testWidgets('muestra el formulario vacío al inicio', (tester) async {
    //   await tester.pumpWidget(const MaterialApp(home: FormScreen()));
    //
    //   expect(find.byKey(const Key('name-field')), findsOneWidget);
    //   expect(find.textContaining('¡Hola'), findsNothing);
    // });

    // ============================================
    // PASO 2: envío válido
    // ============================================
    // Descomenta las siguientes líneas:
    // testWidgets('muestra el saludo al enviar con nombre', (tester) async {
    //   await tester.pumpWidget(const MaterialApp(home: FormScreen()));
    //
    //   await tester.enterText(find.byKey(const Key('name-field')), 'Ana');
    //   await tester.tap(find.byKey(const Key('submit-button')));
    //   await tester.pump();
    //
    //   expect(find.text('¡Hola, Ana!'), findsOneWidget);
    // });

    // ============================================
    // PASO 3: validación del campo vacío
    // ============================================
    // Descomenta las siguientes líneas:
    // testWidgets('muestra el error si el nombre está vacío', (tester) async {
    //   await tester.pumpWidget(const MaterialApp(home: FormScreen()));
    //
    //   await tester.tap(find.byKey(const Key('submit-button')));
    //   await tester.pump();
    //
    //   expect(find.text('El nombre es obligatorio'), findsOneWidget);
    // });
  });
}
