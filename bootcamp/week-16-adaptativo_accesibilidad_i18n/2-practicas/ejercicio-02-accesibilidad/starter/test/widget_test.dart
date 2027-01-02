/// Las pautas que trae flutter_test y lo que oye quien usa un lector de pantalla. Cada paso arregla un test.
library;

import 'package:ejercicio_02_accesibilidad/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('paso 1: todo lo que se toca tiene nombre', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byTooltip('Compartir'), findsOneWidget);
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  testWidgets('paso 2: las estrellas se leen como un solo dato', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.bySemanticsLabel('Calificación: 4 de 5'), findsOneWidget);
  });

  testWidgets('paso 3: el texto tiene contraste suficiente', (tester) async {
    await tester.pumpWidget(const MyApp());
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });

  testWidgets('paso 4: las áreas táctiles miden al menos 48 x 48', (tester) async {
    await tester.pumpWidget(const MyApp());
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await tester.tap(find.byTooltip('Guardar'));
    await tester.pump();
    expect(find.byTooltip('Quitar de guardados'), findsOneWidget);
  });

  testWidgets('paso 5: el cambio de estado se anuncia', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(tester.getSemantics(find.text('Sin guardar')), isSemantics(isLiveRegion: true));
  });

  testWidgets('con la letra al 200 % nada se desborda', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(const MyApp());
    expect(tester.takeException(), isNull);
    expect(find.byType(PlaceScreen), findsOneWidget);
  });
}
