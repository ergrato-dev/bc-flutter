import 'dart:async';

import '../../domain/repositories/notification_repository.dart';

// ============================================
// REPOSITORY IMPL: NotificationRepositoryImpl
// Único archivo que conoce firebase_messaging y flutter_local_notifications —
// el mismo patrón de PhotoRepositoryImpl (semana 13).
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Completa los TODOs 2 a 4. Necesitas importar firebase_messaging,
// flutter_local_notifications y package:flutter/foundation.dart.
class NotificationRepositoryImpl implements NotificationRepository {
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

  @override
  Future<bool> ensurePermission() async {
    // TODO 2: pide el permiso de notificaciones con firebase_messaging. Cubre
    // iOS y Android 13+. Si quedó autorizado o provisional, registra el
    // dispositivo con `register()` y devuelve true (teorías 02 y 04).
    return false;
  }

  @override
  Future<void> initialize() async {
    // TODO 3: mensajes con la app abierta (teorías 02 y 03).
    // - Escucha `onRegistered` e imprime el FID solo en modo debug.
    // - iOS: configura cómo se presentan las notificaciones en foreground.
    // - Android: inicializa flutter_local_notifications, crea el canal y
    //   muestra con él cada mensaje de `onMessage` que traiga `notification`.
    //   Guarda en `payload` la ruta del mensaje.

    // TODO 4: emite en `_routes` la ruta que abrió el usuario (teoría 05) al tocar:
    // - la notificación local del TODO 3, que trae la ruta en `payload`
    // - una notificación con la app en background (`onMessageOpenedApp`)
    // - la notificación que arrancó la app (`getInitialMessage`)
  }
}
