// Falla hasta que completes todos los pasos.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ejercicio_01_cubit_basico/main.dart';

void main() {
  testWidgets('suma, resta y avisa una vez al llegar a 5', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(find.text('-1'), findsOneWidget);

    for (var i = 0; i < 6; i++) {
      expect(find.text('¡Llegaste a 5!'), findsNothing);
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
    }
    expect(find.text('5'), findsOneWidget);
    expect(find.text('¡Llegaste a 5!'), findsOneWidget);
  });
}
