import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'providers/items_cache_box_provider.dart';
import 'providers/shared_preferences_provider.dart';
import 'router/app_router.dart';

// ============================================
// Persistencia Local — Proyecto Semana 8
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo. main() ahora es async: carga
// SharedPreferences y abre el Box de Hive *antes* de runApp(), y los
// inyecta en el árbol de providers vía overrides — así ningún provider que
// los consume necesita ser async solo por esperar I/O de disco (ver
// teoría 02). Tu trabajo esta semana es completar los TODOs de
// lib/providers/favorites_provider.dart (persistir favoritos) y
// lib/repositories/items_repository.dart (CachedItemsRepository.fetchItems).
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  final itemsBox = await Hive.openBox<dynamic>('items_cache');
  final prefs = await SharedPreferences.getInstance();

  runApp(
    MyApp(
      overrides: [
        itemsCacheBoxProvider.overrideWithValue(itemsBox),
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.overrides = const []});

  /// Instancias ya cargadas en main(); en los tests, versiones falsas.
  final List<Override> overrides;

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      overrides: overrides,
      // Sin reintentos automáticos: la app reintenta con un botón (semana 6, teoría 05).
      retry: (retryCount, error) => null,
      child: MaterialApp.router(
        title: 'Domain Persistence App',
        theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
        routerConfig: appRouter,
      ),
    );
  }
}
