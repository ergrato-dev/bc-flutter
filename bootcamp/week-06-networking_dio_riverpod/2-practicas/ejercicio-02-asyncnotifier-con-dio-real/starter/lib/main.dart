/// Ejercicio 02 — AsyncNotifier con Dio Real
/// Qué: combinar Dio (ejercicio 01) con AsyncNotifier (semana 5) para cargar
/// datos reales, y traducir DioException a un mensaje propio.
/// Para qué: es el mecanismo exacto que usarás en el proyecto de esta
/// semana, con un repository de por medio.
library;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// PASO 1: importa Dio y activa la generación de código (main.g.dart)
// Descomenta las siguientes líneas:
// import 'package:dio/dio.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';

// part 'main.g.dart';

void main() {
  debugPrint('--- Ejercicio 02: AsyncNotifier con Dio Real ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      /// Riverpod 3 reintenta solo los providers que fallan, hasta 10 veces, y mientras tanto muestra el
      /// estado de carga. Aquí se desactiva para ver el error de inmediato (teoría 05).
      retry: (retryCount, error) => null,
      child: MaterialApp(
        title: 'Ejercicio 02',
        theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
        home: const HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 02')),
      // PASO 2: muestra la lista
      body: const Placeholder(), // Quita esta línea en el PASO 2
      // Descomenta la siguiente línea:
      // body: const PostsList(),
    );
  }
}

// ============================================
// PASO 1: dioProvider
// ============================================
// Descomenta las siguientes líneas y corre build_runner:
// @Riverpod(keepAlive: true)
// Dio dio(Ref ref) {
//   return Dio(BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'))
//     ..interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
// }

// ============================================
// PASO 2: PostsNotifier con GET real
// ============================================
// Descomenta las siguientes líneas, el `body:` de HomeScreen, y corre build_runner:
// Future<List<String>> fetchTitles(Dio dio) async {
//   final response = await dio.get<List<dynamic>>('/posts');
//   return [for (final json in response.data!) json['title'] as String];
// }
//
// class PostsList extends ConsumerWidget {
//   const PostsList({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final postsAsync = ref.watch(postsProvider);
//     return postsAsync.when(
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, stackTrace) => Center(child: Text('$error')),
//       data: (titles) => ListView.builder(
//         itemCount: titles.length,
//         itemBuilder: (context, index) => ListTile(title: Text(titles[index])),
//       ),
//     );
//   }
// }
//
// @riverpod
// class PostsNotifier extends _$PostsNotifier {
//   @override
//   Future<List<String>> build() async {
//     final dio = ref.watch(dioProvider);
//     return fetchTitles(dio); // Quita esta línea en el PASO 3
// PASO 3: traduce DioException a un mensaje propio (deja este bloque comentado hasta llegar aquí)
//     try {
//       return await fetchTitles(dio);
//     } on DioException catch (e) {
//       if (e.type == DioExceptionType.connectionError) {
//         throw Exception('Sin conexión a internet');
//       }
//       throw Exception('No se pudo cargar la información');
//     }
// PASO 2 (final): descomenta también estas dos llaves
//   }
// }
