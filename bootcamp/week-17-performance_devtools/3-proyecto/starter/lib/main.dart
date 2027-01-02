import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app_router.dart';
import 'core/di/injection_container.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/auth/presentation/cubit/auth_state.dart';
import 'features/items/presentation/cubit/create_item_cubit.dart';
import 'features/items/presentation/cubit/favorites_cubit.dart';
import 'features/items/presentation/cubit/items_cubit.dart';
import 'features/notifications/domain/repositories/notification_repository.dart';
import 'l10n/app_localizations.dart';

// ============================================
// Medición y mejora de rendimiento — Semana 17
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Repite aquí la inicialización de Firebase de la semana 14 para poder ejecutar
// la app. Los tests no la necesitan.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // TODO: inicializa Firebase con las opciones de `firebase_options.dart`, que
  // genera `flutterfire configure`. Sin esto la app no arranca (teoría 01).

  await Hive.initFlutter();
  final itemsBox = await Hive.openBox<dynamic>('items_cache');
  final prefs = await SharedPreferences.getInstance();

  await initDependencies(itemsBox: itemsBox, prefs: prefs);
  await getIt<NotificationRepository>().initialize();

  final router = buildAppRouter(getIt<AuthCubit>());

  openNotificationRoutes(router, getIt<NotificationRepository>().onNotificationRoute);

  runApp(MyApp(router: router));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.router});

  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<AuthCubit>()),
        BlocProvider.value(value: getIt<ItemsCubit>()),
        BlocProvider.value(value: getIt<CreateItemCubit>()),
        BlocProvider.value(value: getIt<FavoritesCubit>()),
      ],
      // FavoritesCubit vive toda la app: sin esto, tras un logout conservaría en memoria los favoritos
      // del usuario anterior.
      child: BlocListener<AuthCubit, AuthState>(
        listenWhen: (previous, current) => current is AuthUnauthenticated,
        listener: (context, state) => context.read<FavoritesCubit>().load(),
        child: MaterialApp.router(
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
          routerConfig: router,
        ),
      ),
    );
  }
}
