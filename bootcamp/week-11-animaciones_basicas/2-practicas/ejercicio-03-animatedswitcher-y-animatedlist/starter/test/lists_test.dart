// Falla hasta que completes todos los pasos.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ejercicio_03_animatedswitcher_y_animatedlist/main.dart';

void main() {
  testWidgets('el estado cambia con un fundido', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Error'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    // A mitad del fundido conviven el estado viejo y el nuevo.
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Error al cargar'), findsOneWidget);
  });

  testWidgets('agregar y quitar mantiene sincronizados los datos y la lista', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Listo'));
    await tester.pumpAndSettle();
    expect(find.byType(AnimatedList), findsOneWidget);

    await tester.tap(find.text('Agregar favorito'));
    await tester.pumpAndSettle();
    expect(find.text('Elemento 3'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove_circle_outline).first);
    await tester.pumpAndSettle();
    expect(find.text('Elemento 1'), findsNothing);
    expect(find.byIcon(Icons.remove_circle_outline), findsNWidgets(2));
  });
}
