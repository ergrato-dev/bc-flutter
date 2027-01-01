import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'router/app_router.dart';

// ============================================
// Migración a Riverpod + AsyncNotifier — Proyecto Semana 5
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo. Tu trabajo esta semana es completar los
// TODOs de lib/screens/home_screen.dart y lib/screens/detail_screen.dart,
// y adaptar lib/models/item.dart y lib/providers/items_provider.dart a tu
// dominio.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ProviderScope vive DENTRO de MyApp, igual que ChangeNotifierProvider en semana 4: así un test
    // que monte `const MyApp()` también lo incluye. En la documentación de Riverpod lo verás en
    // runApp(): también es válido, pero cada test tendría que agregarlo.
    return ProviderScope(
      child: MaterialApp.router(
        title: 'Domain Riverpod App',
        theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
        routerConfig: appRouter,
      ),
    );
  }
}
