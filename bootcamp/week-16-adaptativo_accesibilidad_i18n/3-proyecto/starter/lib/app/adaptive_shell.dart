import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

// ============================================
// SHELL: AdaptiveShell
// Lo que rodea a las pantallas con tabs: la navegación. El ShellRoute de
// app_router.dart le pasa la pantalla actual en `child`.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Completa los TODO 2 y 3 (ver README y teoría 02).
class AdaptiveShell extends StatelessWidget {
  const AdaptiveShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final selectedIndex = location.startsWith('/about') ? 1 : 0;
    void onSelected(int index) => context.go(index == 0 ? '/' : '/about');
    // TODO 3: si WindowSize.of(context) no es compacto, devuelve la navegación
    // lateral (NavigationRail) con los mismos destinos, sin la barra inferior.

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: onSelected,
        // TODO 2: traduce los textos.
        destinations: const [
          NavigationDestination(icon: Icon(Icons.list), label: 'Lista'),
          NavigationDestination(icon: Icon(Icons.info), label: 'Acerca de'),
        ],
      ),
    );
  }
}
