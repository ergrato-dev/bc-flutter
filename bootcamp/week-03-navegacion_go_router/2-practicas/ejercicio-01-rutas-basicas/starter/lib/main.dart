/// Ejercicio 01 — Rutas Básicas con GoRouter
/// Qué: practicar MaterialApp.router, GoRoute, context.push() y context.pop().
/// Para qué: es la configuración mínima de navegación que usarás en el
/// proyecto de esta semana y en el resto del bootcamp.
library;

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

void main() {
  debugPrint('--- Ejercicio 01: Rutas Básicas con GoRouter ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // PASO 1: activa go_router (descomenta antes la primera ruta, al final del archivo)
    return const MaterialApp(home: Scaffold(body: Text('Completa el PASO 1'))); // Quita esta línea en el PASO 1
    // Descomenta la siguiente línea:
    // return MaterialApp.router(routerConfig: router);
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      body: Center(
        child: ElevatedButton(
          // PASO 2: navega al detalle
          onPressed: null, // Quita esta línea en el PASO 2
          // Descomenta la siguiente línea:
          // onPressed: () => context.push('/detail'),
          child: const Text('Ir al detalle'),
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Pantalla de detalle'),
            const SizedBox(height: 12),
            // PASO 3: descomenta el botón de abajo para volver con context.pop()
            // ElevatedButton(
            //   onPressed: () => context.pop(),
            //   child: const Text('Volver'),
            // ),
          ],
        ),
      ),
    );
  }
}

final router = GoRouter(
  routes: [
    // ============================================
    // PASO 1: la primera ruta
    // ============================================
    // Descomenta la siguiente línea:
    // GoRoute(path: '/', builder: (context, state) => const HomeScreen()),

    // ============================================
    // PASO 2: la segunda ruta
    // ============================================
    // Descomenta la siguiente línea:
    // GoRoute(path: '/detail', builder: (context, state) => const DetailScreen()),
  ],
);
