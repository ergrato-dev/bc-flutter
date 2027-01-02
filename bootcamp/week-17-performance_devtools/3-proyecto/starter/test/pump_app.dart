// Arranca la app completa con el tamaño, el idioma y la letra que pida cada test. No lo modifiques.

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:domain_performance_app/app/app_router.dart';
import 'package:domain_performance_app/core/di/injection_container.dart';
import 'package:domain_performance_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:domain_performance_app/features/notifications/domain/repositories/notification_repository.dart';
import 'package:domain_performance_app/main.dart';

import 'fakes.dart';

const phone = Size(360, 740);
const tablet = Size(1100, 800);

/// El router de la última llamada a [pumpApp].
late GoRouter router;

Future<FakeItemsRemote> pumpApp(
  WidgetTester tester, {
  bool loggedIn = true,
  Size size = phone,
  String language = 'es',
  double textScale = 1,
  bool offline = false,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  tester.platformDispatcher.localesTestValue = [Locale(language)];
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAllTestValues);

  final items = await setUpDependencies(loggedIn: loggedIn);
  getIt.registerSingleton<NotificationRepository>(FakeNotifications());
  items.fails = offline;
  router = buildAppRouter(getIt<AuthCubit>());
  await tester.pumpWidget(MyApp(router: router));
  await tester.pumpAndSettle();
  return items;
}
