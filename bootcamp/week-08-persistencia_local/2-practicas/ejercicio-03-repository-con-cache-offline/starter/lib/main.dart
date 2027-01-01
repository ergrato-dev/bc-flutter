/// Ejercicio 03 — Repository con Cache Offline
/// Qué: combinar Dio y Hive en un AsyncNotifier — red primero, cache local
/// como respaldo si la red falla.
/// Para qué: es el patrón exacto de CachedItemsRepository que completarás
/// en el proyecto de esta semana.
library;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart'; // Quita esta línea en el PASO 1: la reemplaza riverpod_annotation
// PASO 1: importa Dio y Hive, y activa la generación de código (main.g.dart)
// Descomenta las siguientes líneas:
// import 'package:dio/dio.dart';
// import 'package:hive_ce_flutter/hive_ce_flutter.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';

// part 'main.g.dart';

void main() async {
  debugPrint('--- Ejercicio 03: Repository con Cache Offline ---');
  // PASO 1: abre el Box antes de runApp() y entrégalo con un override
  runApp(const MyApp()); // Quita esta línea en el PASO 1
  // Descomenta las siguientes líneas:
  // WidgetsFlutterBinding.ensureInitialized();
  // await Hive.initFlutter();
  // final box = await Hive.openBox<dynamic>('quotes_cache');
  // runApp(MyApp(overrides: [itemsBoxProvider.overrideWithValue(box)]));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.overrides = const []});

  final List<Override> overrides;

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      overrides: overrides,
      /// Sin reintentos automáticos: el error se ve de inmediato (semana 6, teoría 05).
      retry: (retryCount, error) => null,
      child: MaterialApp(
        title: 'Ejercicio 03',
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
    // PASO 3: observa el provider
    // Descomenta la siguiente línea:
    // final quotesAsync = ref.watch(quotesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 03')),
      // PASO 3: muestra la lista, o el error con un botón para reintentar
      body: const Placeholder(), // Quita esta línea en el PASO 3
      // Descomenta las siguientes líneas:
      // body: quotesAsync.when(
      //   loading: () => const Center(child: CircularProgressIndicator()),
      //   error: (error, stackTrace) => Center(
      //     child: Column(
      //       mainAxisSize: MainAxisSize.min,
      //       children: [
      //         Text('$error', maxLines: 4, overflow: TextOverflow.ellipsis),
      //         ElevatedButton(
      //           onPressed: () => ref.invalidate(quotesProvider),
      //           child: const Text('Reintentar'),
      //         ),
      //       ],
      //     ),
      //   ),
      //   data: (titles) => ListView.builder(
      //     itemCount: titles.length,
      //     itemBuilder: (context, index) => ListTile(title: Text(titles[index])),
      //   ),
      // ),
    );
  }
}

// ============================================
// PASO 1: dioProvider + itemsBoxProvider
// ============================================
// Descomenta las siguientes líneas y corre build_runner:
// @Riverpod(keepAlive: true)
// Dio dio(Ref ref) {
//   return Dio(BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'));
// }
//
// @riverpod
// Box<dynamic> itemsBox(Ref ref) {
//   throw UnimplementedError('Debe sobreescribirse en main() — ver overrides de MyApp.');
// }

// ============================================
// PASO 2: QuotesNotifier — red primero, cache como respaldo
// ============================================
// Descomenta las siguientes líneas y corre build_runner:
// @riverpod
// class QuotesNotifier extends _$QuotesNotifier {
//   static const _cacheKey = 'titles';
//
//   @override
//   Future<List<String>> build() async {
//     final box = ref.watch(itemsBoxProvider);
//     final dio = ref.watch(dioProvider);
//     try {
//       final response = await dio.get<List<dynamic>>('/posts');
//       final titles = [for (final json in response.data!) json['title'] as String];
//       await box.put(_cacheKey, titles);
//       return titles;
//     } catch (_) {
//       final cached = box.get(_cacheKey) as List?;
//       if (cached != null) return cached.cast<String>();
//       rethrow;
//     }
//   }
// }
