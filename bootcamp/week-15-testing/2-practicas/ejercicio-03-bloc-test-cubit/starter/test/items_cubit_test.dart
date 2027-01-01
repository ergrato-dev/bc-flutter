/// Ejercicio 03 — bloc_test de un Cubit. Completa los pasos en orden.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:ejercicio_03_bloc_test_cubit/domain.dart';
// ============================================
// PASO 1: importar bloc_test y el Cubit
// ============================================
// Descomenta las siguientes líneas:
// import 'package:bloc_test/bloc_test.dart';
// import 'package:ejercicio_03_bloc_test_cubit/items_cubit.dart';

class MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  group('ItemsCubit', () {
    late MockItemsRepository repository;

    setUp(() {
      repository = MockItemsRepository();
      when(() => repository.getItems()).thenAnswer(
        (_) async => const [Item(id: '1', name: 'Laptop', description: 'Portátil')],
      );
    });

    // PASO 1: caso de éxito
    // Descomenta las siguientes líneas:
    // blocTest<ItemsCubit, ItemsState>(
    //   'emite [ItemsLoading, ItemsLoaded] cuando el repository responde',
    //   build: () => ItemsCubit(GetItems(repository)),
    //   act: (cubit) => cubit.fetchItems(),
    //   expect: () => [
    //     const ItemsLoading(),
    //     isA<ItemsLoaded>().having((state) => state.items.single.name, 'nombre', 'Laptop'),
    //   ],
    // );

    // ============================================
    // PASO 2: caso de error
    // ============================================
    // Descomenta las siguientes líneas:
    // blocTest<ItemsCubit, ItemsState>(
    //   'emite [ItemsLoading, ItemsError] cuando el repository lanza',
    //   setUp: () => when(() => repository.getItems()).thenThrow(Exception('sin conexión')),
    //   build: () => ItemsCubit(GetItems(repository)),
    //   act: (cubit) => cubit.fetchItems(),
    //   expect: () => [
    //     const ItemsLoading(),
    //     isA<ItemsError>().having((state) => state.message, 'mensaje', contains('sin conexión')),
    //   ],
    // );
  });
}
