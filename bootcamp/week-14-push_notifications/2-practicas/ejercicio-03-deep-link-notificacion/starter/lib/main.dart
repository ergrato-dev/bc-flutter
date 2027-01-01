/// Ejercicio 03 — Deep Link al Tocar la Notificación
/// Qué: navegar a una pantalla según el `data` de un mensaje FCM, tanto si la
/// app estaba en background como si estaba cerrada.
/// Para qué: quien toca "Tu pedido llegó" espera ver ese pedido, no la
/// pantalla de inicio.
library;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
// ============================================
// PASO 1: importar Firebase (antes corre `flutterfire configure`)
// ============================================
// Descomenta las siguientes líneas:
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'firebase_options.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: '/items/:id',
      builder: (context, state) => DetailScreen(itemId: state.pathParameters['id']!),
    ),
  ],
);

// ============================================
// PASO 2: leer el data del mensaje
// ============================================
// Descomenta las siguientes líneas:
// String? routeFromMessage(RemoteMessage? message) {
//   final itemId = message?.data['itemId'];
//   return message?.data['type'] == 'item_detail' && itemId != null ? '/items/$itemId' : null;
// }
//
// void openMessage(RemoteMessage? message) {
//   final route = routeFromMessage(message);
//   if (route != null) router.push(route);
// }

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ============================================
  // PASO 1: inicializar Firebase antes de runApp()
  // ============================================
  // Descomenta la siguiente línea:
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

Future<void> listenToTaps() async {
  // ============================================
  // PASO 3: conectar los dos toques posibles
  // ============================================
  // Descomenta las siguientes líneas:
  /// Background: la app seguía en memoria.
  // FirebaseMessaging.onMessageOpenedApp.listen(openMessage);
  //
  /// Terminated: el toque arrancó la app. Solo se puede preguntar una vez.
  // openMessage(await FirebaseMessaging.instance.getInitialMessage());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Ejercicio 03',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      routerConfig: router,
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    /// Aquí el router ya tiene la pantalla de inicio: se puede navegar y volver.
    listenToTaps();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 03')),
      body: Center(
        child: ElevatedButton(
          // PASO 2: simula el toque sin necesitar un backend
          onPressed: () => debugPrint('Completa el PASO 2'), // Quita esta línea al completar el PASO 2
          // Descomenta las siguientes líneas:
          // onPressed: () => openMessage(
          //   const RemoteMessage(data: {'type': 'item_detail', 'itemId': '42'}),
          // ),
          child: const Text('Simular notificación'),
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle')),
      body: Center(child: Text('Elemento #$itemId')),
    );
  }
}
