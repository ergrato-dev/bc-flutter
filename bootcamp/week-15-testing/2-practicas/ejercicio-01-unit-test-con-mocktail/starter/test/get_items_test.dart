/// Ejercicio 01 — Unit Test con mocktail. Completa los pasos en orden.
library;

import 'package:flutter_test/flutter_test.dart';
// ============================================
// PASO 1: importar lo que se prueba y declarar el mock
// ============================================
// Descomenta las siguientes líneas:
// import 'package:ejercicio_01_unit_test_con_mocktail/domain.dart';
// import 'package:mocktail/mocktail.dart';
//
// class MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  group('GetItems', () {
    // ============================================
    // PASO 2: programar el mock y escribir el test
    // ============================================
    // Descomenta las siguientes líneas:
    // test('retorna la lista de elementos del repository', () async {
    //   final repository = MockItemsRepository();
    //   when(() => repository.getItems()).thenAnswer(
    //     (_) async => const [Item(id: '1', name: 'Laptop', description: 'Portátil')],
    //   );
    //
    //   final result = await GetItems(repository)();
    //
    //   expect(result.single.name, 'Laptop');
    //   verify(() => repository.getItems()).called(1);
    // });

    // ============================================
    // PASO 3: probar también el fallo
    // ============================================
    // Descomenta las siguientes líneas:
    // test('deja pasar el error del repository', () {
    //   final repository = MockItemsRepository();
    //   when(() => repository.getItems()).thenThrow(Exception('sin conexión'));
    //
    //   expect(() => GetItems(repository)(), throwsException);
    // });
  });
}
