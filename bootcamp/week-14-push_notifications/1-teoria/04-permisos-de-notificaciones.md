# Permisos de Notificaciones

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cuándo exige permiso cada plataforma
- Qué cambió en Android 13 con `POST_NOTIFICATIONS`
- Cómo solicitar el permiso con `firebase_messaging` de forma que cubra ambas plataformas
- Los valores de `AuthorizationStatus` y qué significa cada uno

## 📋 Conceptos Clave

### 1. Un solo método para las dos plataformas

```dart
Future<bool> ensurePermission() async {
  final settings = await FirebaseMessaging.instance.requestPermission();
  return settings.authorizationStatus == AuthorizationStatus.authorized ||
      settings.authorizationStatus == AuthorizationStatus.provisional;
}
```

- **iOS** siempre ha exigido el permiso: muestra un diálogo del sistema.
- **Android 13 o superior** exige `POST_NOTIFICATIONS`, un permiso runtime como el de cámara.
- **Android 12 o anterior** no muestra diálogo: responde según los ajustes de la app.

### 2. `AuthorizationStatus` — los cuatro estados

| Valor | Significado |
|---|---|
| `authorized` | Usuario concedió el permiso |
| `denied` | Usuario lo rechazó — en iOS no se puede volver a preguntar, solo desde Ajustes |
| `notDetermined` | Aún no se ha preguntado |
| `provisional` | iOS: notificaciones silenciosas, sin diálogo (solo aparecen en el centro de notificaciones) |

> 💡 **Diferencia con `permission_handler`** (semana 13): `PermissionStatus` es el enum genérico
> de `permission_handler` para cámara, ubicación, etc. `AuthorizationStatus` es específico de
> `firebase_messaging` — nombres distintos para el mismo concepto de "estado de un permiso".

### 3. ¿Y `permission_handler`?

La semana 13 usó `permission_handler` para la cámara. También cubre las notificaciones
(`Permission.notification`), pero aquí sobra: `requestPermission()` ya pide `POST_NOTIFICATIONS`, y el manifest de
`firebase_messaging` ya lo declara. Pedirlo por los dos caminos repite trabajo. Una app con notificaciones locales y sin
Firebase sí lo necesitaría, y tendría que declarar el permiso ella misma.

### 4. Registrar después de autorizar

Con el permiso concedido se llama `register()` (teoría 02). En Android el registro funciona aun sin permiso, pero los
mensajes con `notification` no se muestran: para el usuario es como si no llegaran.

### 5. Casos de Uso Móvil

Uber pide el permiso de notificaciones justo después del primer viaje solicitado, no al abrir la
app por primera vez — el contexto ("vas a necesitar saber cuándo llega tu conductor") aumenta la
tasa de aceptación frente a pedirlo en frío al arrancar.

## ⚠️ Errores Comunes

- **Pedir el permiso apenas abre la app**: sin contexto, los usuarios tienden a rechazarlo — y
  en iOS, si lo rechazan, solo pueden revertirlo manualmente desde Ajustes.
- **Probar solo en un emulador con Android 12**: allí todo funciona sin pedir nada. Usa uno con Android 13 o superior.
- **Tratar `provisional` como denegado**: en iOS significa que los mensajes sí llegan, en silencio.

## 📚 Recursos Adicionales

- [FCM — Permisos en Flutter](https://firebase.google.com/docs/cloud-messaging/flutter/receive#request_permissions)
- [Android — permiso POST_NOTIFICATIONS](https://developer.android.com/develop/ui/views/notifications/notification-permission)
- [permission_handler — pub.dev](https://pub.dev/packages/permission_handler)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Los cuatro valores de `AuthorizationStatus`
- [ ] Qué cambió en Android 13 respecto a versiones anteriores
- [ ] Por qué el momento en que se pide el permiso importa
