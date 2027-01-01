/// Ejercicio 03 — Interceptor y Guard de Rutas
/// Qué: un interceptor de Dio que agrega un header a cada request, y un
/// GoRouter reconstruido como provider que redirige según el estado de auth.
/// Para qué: es el mecanismo exacto que conectarás con login real y
/// flutter_secure_storage en el proyecto de esta semana.
library;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// PASO 1: importa Dio y activa la generación de código (main.g.dart)
// Descomenta las siguientes líneas:
// import 'package:dio/dio.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';
// PASO 3: importa go_router
// Descomenta la siguiente línea:
// import 'package:go_router/go_router.dart';
// PASO 1 (final): la directiva part va después de todos los import

// part 'main.g.dart';

void main() {
  debugPrint('--- Ejercicio 03: Interceptor y Guard de Rutas ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => const ProviderScope(child: AppView());
}

/// Está separado de MyApp porque `ref` solo funciona por debajo de ProviderScope.
class AppView extends ConsumerWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // PASO 3: usa el router con guard
    return const MaterialApp(title: 'Ejercicio 03', home: LoginScreen()); // Quita esta línea en el PASO 3
    // Descomenta las siguientes líneas:
    // return MaterialApp.router(
    //   title: 'Ejercicio 03',
    //   theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
    //   routerConfig: ref.watch(appRouterProvider),
    // );
  }
}

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: ElevatedButton(
          // PASO 1: inicia sesión
          onPressed: null, // Quita esta línea en el PASO 1
          // Descomenta la siguiente línea:
          // onPressed: () => ref.read(authProvider.notifier).login(),
          child: const Text('Iniciar sesión'),
        ),
      ),
    );
  }
}

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  // PASO 2: resultado de la petición
  final _headersResult = ''; // Quita esta línea en el PASO 2
  // Descomenta la siguiente línea:
  // String _headersResult = '';

  Future<void> _checkHeaders() async {
    // PASO 2: muestra los headers que recibió cada servidor
    // Descomenta las siguientes líneas:
    // final dio = ref.read(dioProvider);
    // final own = await dio.get<Map<String, dynamic>>('/headers');
    // final other = await dio.get<Map<String, dynamic>>('https://postman-echo.com/headers');
    // if (!mounted) return;
    // setState(() => _headersResult = 'httpbin.org: ${own.data}\n\npostman-echo.com: ${other.data}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            // PASO 1: cierra la sesión
            onPressed: null, // Quita esta línea en el PASO 1
            // Descomenta la siguiente línea:
            // onPressed: () => ref.read(authProvider.notifier).logout(),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: _checkHeaders,
              child: const Text('Ver headers enviados'),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(_headersResult, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// PASO 1: AuthNotifier y dioProvider
// ============================================
// Descomenta las siguientes líneas, deja comentado el bloque del PASO 2, y corre build_runner:
// @riverpod
// class AuthNotifier extends _$AuthNotifier {
//   @override
//   bool build() => false;
//
//   void login() => state = true;
//   void logout() => state = false;
// }
//
// @Riverpod(keepAlive: true)
// Dio dio(Ref ref) {
//   final dio = Dio(BaseOptions(baseUrl: 'https://httpbin.org'));
// PASO 2: interceptor que agrega el header, solo para el servidor que emitió el token
//   dio.interceptors.add(
//     InterceptorsWrapper(
//       onRequest: (options, handler) {
//         if (ref.read(authProvider) && options.uri.host == 'httpbin.org') {
//           options.headers['Authorization'] = 'Bearer demo-token';
//         }
//         handler.next(options);
//       },
//     ),
//   );
// PASO 1 (final): cierra la función
//   return dio;
// }

// ============================================
// PASO 3: appRouterProvider con redirect
// ============================================
// Descomenta las siguientes líneas y corre build_runner:
// @riverpod
// GoRouter appRouter(Ref ref) {
//   final isLoggedIn = ref.watch(authProvider);
//   return GoRouter(
//     initialLocation: isLoggedIn ? '/' : '/login',
//     redirect: (context, state) {
//       final loggingIn = state.uri.toString() == '/login';
//       if (!isLoggedIn && !loggingIn) return '/login';
//       if (isLoggedIn && loggingIn) return '/';
//       return null;
//     },
//     routes: [
//       GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
//       GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
//     ],
//   );
// }
