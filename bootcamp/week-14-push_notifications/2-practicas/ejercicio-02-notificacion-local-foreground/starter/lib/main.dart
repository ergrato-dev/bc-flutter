/// Ejercicio 02 — Notificación Local en Foreground
/// Qué: mostrar una notificación cuando llega un mensaje FCM con la app
/// abierta.
/// Para qué: con la app en primer plano, el sistema no muestra nada por su
/// cuenta: tu código decide.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
// ============================================
// PASO 1: importar los paquetes (antes corre `flutterfire configure`)
// ============================================
// Descomenta las siguientes líneas:
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'firebase_options.dart';

// ============================================
// PASO 2: preparar las notificaciones en cada plataforma
// ============================================
// Descomenta las siguientes líneas:
// final _localNotifications = FlutterLocalNotificationsPlugin()
//     .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
//
// const _channel = AndroidNotificationChannel(
//   'high_importance_channel',
//   'Notificaciones importantes',
//   importance: Importance.max,
// );

Future<void> setUpNotifications() async {
  // PASO 2: presentación en iOS, plugin y canal en Android
  // Descomenta las siguientes líneas:
  /// iOS muestra el mensaje por sí mismo si se le pide.
  // await FirebaseMessaging.instance
  //     .setForegroundNotificationPresentationOptions(alert: true, badge: true, sound: true);
  //
  /// Android necesita el plugin local y un canal. En iOS _localNotifications es null.
  // await _localNotifications?.initialize(
  //   settings: const AndroidInitializationSettings('@mipmap/ic_launcher'),
  // );
  // await _localNotifications?.createNotificationChannel(_channel);
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ============================================
  // PASO 1: inicializar Firebase antes de runApp()
  // ============================================
  // Descomenta la siguiente línea:
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await setUpNotifications();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 02',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _subscriptions = <StreamSubscription<Object?>>[];

  @override
  void initState() {
    super.initState();
    // ============================================
    // PASO 3: escuchar onMessage y mostrar la notificación
    // ============================================
    // Descomenta las siguientes líneas:
    // final messaging = FirebaseMessaging.instance;
    // _subscriptions.addAll([
    //   messaging.onRegistered.listen((fid) {
    //     if (kDebugMode) debugPrint('FID: $fid');
    //   }),
    //   FirebaseMessaging.onMessage.listen(_showLocalNotification),
    // ]);
    // messaging.requestPermission().then((_) => messaging.register());
  }

  // PASO 3: mostrar la notificación local
  // Descomenta las siguientes líneas:
  // Future<void> _showLocalNotification(RemoteMessage message) async {
  //   final notification = message.notification;
  //   if (notification == null) return;
  //   await _localNotifications?.show(
  //     id: notification.hashCode,
  //     title: notification.title,
  //     body: notification.body,
  //     notificationDetails: AndroidNotificationDetails(
  //       _channel.id,
  //       _channel.name,
  //       importance: Importance.max,
  //       priority: Priority.high,
  //     ),
  //   );
  // }

  @override
  void dispose() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 02')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'App en primer plano.\nEnvía un mensaje de prueba desde\nFirebase Console para verlo aquí.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
