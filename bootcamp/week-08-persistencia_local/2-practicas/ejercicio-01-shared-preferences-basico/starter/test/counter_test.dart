// Falla hasta que completes los pasos 2 y 3.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ejercicio_01_shared_preferences_basico/main.dart';

void main() {
  testWidgets('arranca con el valor guardado y guarda cada cambio', (tester) async {
    SharedPreferences.setMockInitialValues({'counter': 5});
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(MyApp(prefs: prefs));
    expect(find.text('5'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('6'), findsOneWidget);
    expect(prefs.getInt('counter'), 6);
  });
}
