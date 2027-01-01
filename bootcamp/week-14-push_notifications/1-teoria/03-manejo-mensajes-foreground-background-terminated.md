# Manejo de Mensajes: Foreground, Background y Terminated

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Los tres estados posibles de la app cuando llega un mensaje FCM
- Qué callback de `firebase_messaging` corresponde a cada estado
- Por qué el sistema no muestra el mensaje en foreground y cómo resolverlo en cada plataforma
- Cómo mostrar una notificación local con `flutter_local_notifications`

## 📋 Conceptos Clave

### 1. Los tres estados de la app

Un mensaje FCM puede llegar mientras la app está en tres estados distintos, y cada uno dispara
un callback diferente:

![Ciclo de vida de un mensaje FCM según el estado de la app](../0-assets/01-fcm-message-lifecycle.svg)

| Estado | La app está... | Callback |
|---|---|---|
| **Foreground** | Abierta y visible | `FirebaseMessaging.onMessage` |
| **Background** | Minimizada, corriendo en memoria | `FirebaseMessaging.onMessageOpenedApp` (al tocar) |
| **Terminated** | Cerrada por completo | `FirebaseMessaging.instance.getInitialMessage()` |

> 💡 **Diferencia con otros frameworks**: en desarrollo web, el Service Worker maneja push
> incluso con la pestaña cerrada gracias al navegador. En mobile no hay equivalente único — el
> sistema operativo (no tu código) decide si despierta la app o solo muestra la notificación en
> la bandeja del sistema.

### 2. Foreground — tú decides si se muestra

Con la app abierta, ni Android ni iOS muestran el mensaje por su cuenta. FCM solo lo entrega a tu código. Cada
plataforma se resuelve distinto:

- **iOS** lo muestra si se lo pides una vez, al arrancar:

  ```dart
  await FirebaseMessaging.instance
      .setForegroundNotificationPresentationOptions(alert: true, badge: true, sound: true);
  ```

- **Android** no tiene esa opción: escuchas `onMessage` y creas tú una notificación local.

### 3. `flutter_local_notifications` — la notificación local en Android

Android 8+ exige que cada notificación pertenezca a un **canal**, que debe existir antes de mostrarla:

```dart
// En iOS devuelve null: allí no hace falta.
final android = FlutterLocalNotificationsPlugin()
    .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

const channel = AndroidNotificationChannel(
  'high_importance_channel',
  'Notificaciones importantes',
  importance: Importance.max,
);

Future<void> setUpForeground() async {
  await android?.initialize(
    settings: const AndroidInitializationSettings('@mipmap/ic_launcher'), // ícono por defecto
  );
  await android?.createNotificationChannel(channel);

  FirebaseMessaging.onMessage.listen((message) {
    final notification = message.notification;
    if (notification == null) return; // mensaje solo de datos: nada que mostrar
    android?.show(
      id: notification.hashCode, // un id repetido reemplaza la notificación anterior
      title: notification.title,
      body: notification.body,
      notificationDetails: AndroidNotificationDetails(channel.id, channel.name),
    );
  });
}
```

El paquete exige dos ajustes en `android/app/build.gradle.kts`: `compileSdk = 37` y *desugaring*, que permite usar
clases nuevas de Java en versiones viejas de Android. El ejercicio 02 los muestra.

### 4. Background handler — función top-level obligatoria

Cuando la app está en background, Android puede despertarla en un **isolate separado** para
procesar el mensaje antes de que el usuario lo toque. Ese código debe ser una función top-level
(fuera de cualquier clase), porque el isolate no tiene acceso al estado de tus widgets:

```dart
// Debe estar FUERA de cualquier clase, y registrarse antes de runApp().
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Aquí NO hay acceso a BuildContext ni a providers/cubits — solo a datos
  // del propio mensaje. Útil para actualizar un contador local o loguear.
  debugPrint('Mensaje en background: ${message.messageId}');
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  runApp(const MyApp());
}
```

### 5. Terminated — el mensaje que abrió la app

Si el usuario tocó una notificación con la app completamente cerrada, hay que preguntarle a FCM
si fue así **una sola vez**, al arrancar:

```dart
Future<void> checkInitialMessage() async {
  final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
  if (initialMessage != null) {
    // La app se abrió por esta notificación — navegar según su payload
    // (ver teoría 05, deep linking).
  }
}
```

## ⚠️ Errores Comunes

- **Esperar que el mensaje aparezca solo en foreground**: eso ocurre en background y terminated, donde lo muestra el
  sistema operativo.
- **Poner el background handler dentro de una clase o como closure**: falla en tiempo de
  ejecución — debe ser una función top-level con `@pragma('vm:entry-point')`.
- **Navegar con `getInitialMessage()` antes de que el inicio esté montado**: la ruta se pierde (ver teoría 05).

## 📚 Recursos Adicionales

- [FCM — Recibir mensajes en Flutter](https://firebase.google.com/docs/cloud-messaging/flutter/receive-messages)
- [flutter_local_notifications — pub.dev](https://pub.dev/packages/flutter_local_notifications)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué callback corresponde a cada uno de los tres estados
- [ ] Por qué el foreground necesita mostrar la notificación manualmente
- [ ] Por qué el background handler debe ser una función top-level
