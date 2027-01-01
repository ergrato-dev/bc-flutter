/// Ejercicio 02 — AsyncNotifier y AsyncValue
/// Qué: practicar un provider async y el manejo de AsyncValue con .when().
/// Para qué: es el mecanismo exacto que usarás en semana 6 para consumir
/// APIs REST reales con Dio.
library;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// PASO 1: activa la generación de código (main.g.dart)
// Descomenta las siguientes líneas:
// import 'package:riverpod_annotation/riverpod_annotation.dart';

// part 'main.g.dart';

void main() {
  debugPrint('--- Ejercicio 02: AsyncNotifier y AsyncValue ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        title: 'Ejercicio 02',
        theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
        home: const HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 02'),
        // PASO 3: agrega un elemento a la lista ya cargada
        // Descomenta las siguientes líneas:
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.add),
        //     onPressed: () => ref.read(itemsProvider.notifier).addItem('Nuevo elemento'),
        //   ),
        // ],
      ),
      // PASO 2: muestra la lista
      body: const Placeholder(), // Quita esta línea en el PASO 2
      // Descomenta la siguiente línea:
      // body: const ItemsList(),
    );
  }
}

// ============================================
// PASO 1: Provider asíncrono
// ============================================
// Descomenta las siguientes líneas y corre build_runner:
// @riverpod
// class ItemsNotifier extends _$ItemsNotifier {
//   @override
//   Future<List<String>> build() async {
//     await Future.delayed(const Duration(milliseconds: 800));
//     return ['Elemento 1', 'Elemento 2', 'Elemento 3'];
//   }
//
//   Future<void> addItem(String name) async {
//     final current = await future;
//     state = AsyncData([...current, name]);
//   }
// }

// ============================================
// PASO 2: Manejar AsyncValue con .when()
// ============================================
// Descomenta las siguientes líneas y el `body:` de HomeScreen:
// class ItemsList extends ConsumerWidget {
//   const ItemsList({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final itemsAsync = ref.watch(itemsProvider);
//     return itemsAsync.when(
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, stackTrace) => Center(child: Text('Error: $error')),
//       data: (items) => ListView.builder(
//         itemCount: items.length,
//         itemBuilder: (context, index) => ListTile(title: Text(items[index])),
//       ),
//     );
//   }
// }
