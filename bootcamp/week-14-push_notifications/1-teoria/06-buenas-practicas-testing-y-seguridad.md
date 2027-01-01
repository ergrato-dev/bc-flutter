# Buenas Prácticas: Testing y Seguridad

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Por qué envolver `FirebaseMessaging` en un repository lo hace testeable
- Cómo probar el resto de la app con una implementación falsa
- Por qué el envío de notificaciones nunca debe iniciarse desde el cliente
- Otras buenas prácticas de UX y batería

## 📋 Conceptos Clave

### 1. `FirebaseMessaging.instance` no se puede instanciar en tests

Igual que con `geolocator` o `image_picker` (semana 13), `FirebaseMessaging` depende de
plugins nativos — no está disponible en el entorno de test de `flutter_test`. La solución es la
misma: una interfaz de repository que el resto de la app consume, y una implementación real que
envuelve el SDK.

```dart
// domain/repositories/notification_repository.dart
abstract class NotificationRepository {
  Future<bool> ensurePermission();
  Future<void> initialize();
  Stream<String> get onNotificationRoute;
}
```

La interfaz habla el idioma de la app —permiso, ruta—, no el de Firebase. Si devolviera `RemoteMessage`, todo el que la
use tendría que importar `firebase_messaging`, y la separación no serviría de nada.

### 2. Testear con una clase falsa

El resto de la app depende de `NotificationRepository`, no de Firebase. En un test basta una clase que la implemente:

```dart
class FakeNotificationRepository implements NotificationRepository {
  var asked = false;

  @override
  Future<bool> ensurePermission() async => asked = true;

  @override
  Future<void> initialize() async {}

  @override
  Stream<String> get onNotificationRoute => const Stream.empty();
}

// ...iniciar sesión con AuthCubit y verificar que `asked` quedó en true.
```

La semana 15 muestra `mocktail`, que genera estas clases por ti. Los tests del proyecto van un paso más abajo: simulan el
lado nativo para probar la implementación real.

### 3. La credencial del servidor nunca viaja al cliente

Un backend envía mensajes con la API HTTP v1 de FCM y una **cuenta de servicio** del proyecto. Esa credencial permite
escribir a cualquier dispositivo de tu app. Si se incluye en el código, se puede extraer del APK y usar para enviar spam
a todos tus usuarios. La antigua *server key*, que aún aparece en tutoriales, ya no funciona.

> ⚠️ El envío de notificaciones **siempre** ocurre desde un backend propio o desde Cloud
> Functions — nunca desde la app Flutter. La app solo **recibe** mensajes, nunca los envía.

### 4. UX: no abusar de las notificaciones

- Pedir el permiso con contexto (ver teoría 04), no en el primer frame
- Agrupar notificaciones relacionadas en un mismo `NotificationChannel` (Android) para que el
  usuario pueda silenciarlas selectivamente sin perder las demás
- Dar siempre una opción dentro de la app para desactivar categorías específicas
  (`unsubscribeFromTopic`), no solo a nivel de sistema operativo

### 5. Batería y `onBackgroundMessage`

El background handler (teoría 03) corre en un isolate que el sistema operativo puede matar en
cualquier momento tras completarlo — no uses esa función para trabajo largo (llamadas de red
lentas, escritura pesada a disco). Mantenla corta y enfocada en actualizar estado local o
loguear.

## ⚠️ Errores Comunes

- **Escribir tests que inicializan Firebase de verdad**: fallan en CI porque no hay
  `google-services.json` real — siempre mockear detrás de la interfaz del repository.
- **Incluir la cuenta de servicio en el repositorio**, aunque sea "solo para pruebas" — los
  repositorios públicos son rastreados por bots que buscan credenciales filtradas.
- **Suscribir a demasiados topics por defecto**: aumenta el ruido y la tasa de desinstalación —
  el usuario debe optar explícitamente por cada categoría.

## 📚 Recursos Adicionales

- [FCM — Guía de arquitectura de servidor](https://firebase.google.com/docs/cloud-messaging/server-environment)
- [OWASP — Mobile Top 10, M10: seguridad de credenciales](https://owasp.org/www-project-mobile-top-10/)

## ✅ Checklist de Verificación

Antes de pasar a las prácticas, verifica que entiendes:

- [ ] Por qué `NotificationRepository` hace testeable el código que usa FCM
- [ ] Por qué la cuenta de servicio nunca debe estar en el cliente
- [ ] Qué limitaciones tiene el background handler en cuanto a batería y tiempo
