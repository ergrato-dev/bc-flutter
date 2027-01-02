/// Comprueba que el cálculo no bloquea y que salir de la pantalla no rompe nada.
library;

import 'dart:async';

import 'package:ejercicio_03_isolates/main.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('el resultado es el mismo que sin isolate', () async {
    expect(await loadReport(sampleSales), computeReport(sampleSales));
  });

  test('mientras se calcula, el hilo de la interfaz sigue atendiendo eventos', () async {
    var attended = false;
    final report = loadReport(sampleSales);
    Timer.run(() => attended = true);
    await report;
    expect(attended, isTrue, reason: 'el cálculo bloqueó el hilo: el temporizador no corrió');
  });

  testWidgets('salir de la pantalla durante el cálculo no lanza errores', (tester) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(const MyApp());
      await tester.tap(find.text('Calcular informe'));
      await tester.pump();
      await tester.pumpWidget(const SizedBox());
      await loadReport(sampleSales);
      await Future<void>.delayed(const Duration(milliseconds: 200));
    });
    expect(tester.takeException(), isNull);
  });
}
