/// Ejercicio 01 — Dio Básico e Interceptors
/// Qué: practicar la configuración de Dio (BaseOptions, interceptors) y un
/// GET real, sin Riverpod de por medio todavía.
/// Para qué: separar el concepto de Dio del concepto de AsyncNotifier antes
/// de combinarlos en el ejercicio 02.
library;

import 'package:material_ui/material_ui.dart';
// PASO 1: importa Dio
// Descomenta la siguiente línea:
// import 'package:dio/dio.dart';

void main() {
  debugPrint('--- Ejercicio 01: Dio Básico e Interceptors ---');
  // PASO 2: muestra cada request y cada response en la consola
  // Descomenta la siguiente línea:
  // dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 01',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 01')),
      // PASO 3: muestra el título del post
      body: const Placeholder(), // Quita esta línea en el PASO 3
      // Descomenta la siguiente línea:
      // body: const PostTitle(),
    );
  }
}

// ============================================
// PASO 1: Instancia de Dio con BaseOptions
// ============================================
// Descomenta las siguientes líneas:
// final dio = Dio(
//   BaseOptions(
//     baseUrl: 'https://jsonplaceholder.typicode.com',
//     connectTimeout: const Duration(seconds: 10),
//     receiveTimeout: const Duration(seconds: 10),
//   ),
// );

// ============================================
// PASO 3: GET real con FutureBuilder
// ============================================
/// El Future se guarda fuera de build(): si se creara dentro, cada redibujado repetiría la petición.
// Descomenta las siguientes líneas:
// final postRequest = dio.get<Map<String, dynamic>>('/posts/1');
//
// class PostTitle extends StatelessWidget {
//   const PostTitle({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder(
//       future: postRequest,
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         }
//         if (snapshot.hasError) {
//           return Center(child: Text('Error: ${snapshot.error}'));
//         }
//         return Padding(
//           padding: const EdgeInsets.all(16),
//           child: Text(snapshot.data!.data!['title'] as String),
//         );
//       },
//     );
//   }
// }
