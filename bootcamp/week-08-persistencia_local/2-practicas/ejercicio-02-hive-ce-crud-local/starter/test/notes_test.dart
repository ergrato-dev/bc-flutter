// Falla hasta que completes los pasos 2 y 3.
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ejercicio_02_hive_ce_crud_local/main.dart';

void main() {
  testWidgets('agrega y elimina una nota', (tester) async {
    // Con `bytes`, el Box vive en memoria: el test no toca el disco.
    final box = await Hive.openBox<String>('notes', bytes: Uint8List(0));
    await tester.pumpWidget(MyApp(notesBox: box));

    await tester.enterText(find.byType(TextField), 'Comprar pan');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ListTile, 'Comprar pan'), findsOneWidget);
    expect(box.values, ['Comprar pan']);

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();
    expect(find.byType(ListTile), findsNothing);
    expect(box.values, isEmpty);
  });
}
