import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../domain/repositories/notification_repository.dart';

// ============================================
// REPOSITORY IMPL: NotificationRepositoryImpl
// Único archivo que conoce firebase_messaging y flutter_local_notifications —
// el mismo patrón de PhotoRepositoryImpl (semana 13).
// ============================================
class NotificationRepositoryImpl implements NotificationRepository {
  static const _channel = AndroidNotificationChannel(
    'high_importance_channel',
    'Notificaciones importantes',
    importance: Importance.max,
  );

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final _localNotifications = FlutterLocalNotificationsPlugin();

  /// Sin `.broadcast()` a propósito: este stream guarda lo emitido hasta que
  /// alguien escucha. La ruta de un arranque en frío sale antes de eso.
  final _routes = StreamController<String>();

  @override
  Stream<String> get onNotificationRoute => _routes.stream;

  /// Convención del curso: `{'type': 'item_detail', 'itemId': '42'}`.
  /// Devuelve null si el mensaje no apunta a ningún elemento.
  static String? routeFromData(Map<String, dynamic> data) {
    final itemId = data['itemId'];
    return data['type'] == 'item_detail' && itemId != null ? '/items/$itemId' : null;
  }

  void _open(String? route) {
    if (route != null && route.isNotEmpty) _routes.add(route);
  }

  @override
  Future<bool> ensurePermission() async {
    final settings = await _messaging.requestPermission();
    final granted = settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;
    if (granted) await _messaging.register();
    return granted;
  }

  @override
  Future<void> initialize() async {
    // El FID permite enviar mensajes a este dispositivo: nunca va al log de release.
    _messaging.onRegistered.listen((fid) {
      if (kDebugMode) debugPrint('FID: $fid');
    });

    // iOS muestra por sí mismo los mensajes en foreground si se le pide.
    await _messaging.setForegroundNotificationPresentationOptions(alert: true, badge: true, sound: true);

    // Android no: hay que mostrar una notificación local. En iOS `android` es null.
    final android = _localNotifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await android?.initialize(
      settings: const AndroidInitializationSettings('@mipmap/ic_launcher'),
      onDidReceiveNotificationResponse: (response) => _open(response.payload),
    );
    await android?.createNotificationChannel(_channel);
    FirebaseMessaging.onMessage.listen((message) {
      final notification = message.notification;
      if (notification == null) return;
      android?.show(
        id: notification.hashCode,
        title: notification.title,
        body: notification.body,
        notificationDetails: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          importance: Importance.max,
          priority: Priority.high,
        ),
        payload: routeFromData(message.data),
      );
    });

    // Background: la app seguía en memoria.
    FirebaseMessaging.onMessageOpenedApp.listen((message) => _open(routeFromData(message.data)));

    // Terminated: el toque arrancó la app.
    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) _open(routeFromData(initialMessage.data));
  }
}
