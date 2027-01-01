import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'providers/items_cache_box_provider.dart';
import 'providers/shared_preferences_provider.dart';
import 'router/app_router.dart';

// ============================================
// Autenticación Completa — Proyecto Semana 9
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo. main() sigue igual que semana 8 —
// secureStorageProvider (nuevo esta semana) no necesita override aquí, es
// síncrono (ver teoría 03). MyApp observa appRouterProvider, que se
// reconstruye completo en cada login/logout (ver teoría 05). Tu trabajo esta
// semana es completar los TODOs de lib/providers/auth_provider.dart (guardar
// los tokens, limpiar al cerrar sesión) y de
// lib/services/auth_interceptor.dart (enviar el token y renovarlo).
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
      child: Consumer(
        builder: (context, ref, child) => MaterialApp.router(
          title: 'Domain Auth App',
          theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
          routerConfig: ref.watch(appRouterProvider),
        ),
      ),
    );
  }
}
