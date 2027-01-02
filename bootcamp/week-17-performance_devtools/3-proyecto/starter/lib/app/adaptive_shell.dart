import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../core/layout/window_size.dart';
import '../l10n/app_localizations.dart';

// ============================================
// SHELL: AdaptiveShell
// Lo que rodea a las pantallas con tabs: la navegación. El ShellRoute de
// app_router.dart le pasa la pantalla actual en `child`.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo — no necesitas modificarlo.
class AdaptiveShell extends StatelessWidget {
  const AdaptiveShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final selectedIndex = location.startsWith('/about') ? 1 : 0;
    void onSelected(int index) => context.go(index == 0 ? '/' : '/about');
    final l10n = AppLocalizations.of(context);
    final destinations = [
      (icon: Icons.list, label: l10n.navList),
      (icon: Icons.info, label: l10n.navAbout),
    ];

    if (WindowSize.of(context) == WindowSize.compact) {
      return Scaffold(
        body: child,
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: onSelected,
          destinations: [
            for (final d in destinations) NavigationDestination(icon: Icon(d.icon), label: d.label),
          ],
        ),
      );
    }
    return Scaffold(
      body: Row(
        children: [
          SafeArea(
            child: NavigationRail(
              selectedIndex: selectedIndex,
              onDestinationSelected: onSelected,
              labelType: NavigationRailLabelType.all,
              destinations: [
                for (final d in destinations)
                  NavigationRailDestination(icon: Icon(d.icon), label: Text(d.label)),
              ],
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: child),
        ],
      ),
    );
  }
}
