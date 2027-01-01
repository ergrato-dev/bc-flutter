/// Ejercicio 03 — ShellRoute y Navegación por Tabs
/// Qué: practicar ShellRoute con una NavigationBar persistente entre 2 tabs.
/// Para qué: es el mismo patrón que usarás en el proyecto de esta semana
/// para separar "Lista" de "Acerca de" sin reconstruir la barra inferior.
library;

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

void main() {
  debugPrint('--- Ejercicio 03: ShellRoute y Navegación por Tabs ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: _router);
  }
}

/// Qué pestaña corresponde a la ruta actual. La usarás en el PASO 1.
int indexForLocation(String location) => location.startsWith('/about') ? 1 : 0;

final tabRoutes = [
  GoRoute(path: '/', builder: (context, state) => const HomeTab()),
  // ============================================
  // PASO 2: la segunda pestaña
  // ============================================
  // Descomenta la siguiente línea:
  // GoRoute(path: '/about', builder: (context, state) => const AboutTab()),
];

final _router = GoRouter(
  routes: [
    // ============================================
    // PASO 1: ShellRoute con la barra inferior compartida
    // ============================================
    ...tabRoutes, // Quita esta línea en el PASO 1
    // Descomenta las siguientes líneas:
    // ShellRoute(
    //   builder: (context, state, child) {
    //     return Scaffold(
    //       body: child,
    //       bottomNavigationBar: NavigationBar(
    //         selectedIndex: indexForLocation(state.uri.path),
    //         onDestinationSelected: (index) => context.go(index == 0 ? '/' : '/about'),
    //         destinations: const [
    //           NavigationDestination(icon: Icon(Icons.list), label: 'Inicio'),
    //           NavigationDestination(icon: Icon(Icons.info), label: 'Acerca de'),
    //         ],
    //       ),
    //     );
    //   },
    //   routes: tabRoutes,
    // ),
  ],
);

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Pestaña Inicio'));
  }
}

class AboutTab extends StatelessWidget {
  const AboutTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Pestaña Acerca de'));
  }
}
