# Ejercicio 02 — Notificación Local en Foreground

> Muestra una notificación visible cuando llega un mensaje FCM con la app abierta — Android no
> lo hace automáticamente en ese estado.

## 🎯 Objetivos

- Crear un `NotificationChannel` de Android con `flutter_local_notifications`
- Escuchar `FirebaseMessaging.onMessage` para detectar mensajes en foreground
- Mostrar una notificación local con el título/cuerpo del mensaje recibido

## 📋 Requisitos

- Flutter SDK local configurado, emulador/simulador corriendo
- Teoría 03 de esta semana completada
- Tu propio proyecto de Firebase (repite el Paso 0-1 del ejercicio 01 con este starter si usas
  un proyecto nuevo)

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutterfire configure   # genera firebase_options.dart para este starter
flutter run
```

Antes de `flutter run`, prepara el proyecto nativo:

- **Android**, en `android/app/src/main/AndroidManifest.xml`, dentro de `<application>`:
  `<meta-data android:name="firebase_messaging_installation_id_enabled" android:value="true"/>`
- **iOS**, en `ios/Runner/Info.plist`: la clave `FirebaseMessagingInstallationIdEnabled` con valor `<true/>`
- `android/app/build.gradle.kts`, que `flutter_local_notifications` exige: dentro de `android { }` cambia
  `compileSdk = flutter.compileSdkVersion` por `compileSdk = 37` y agrega `isCoreLibraryDesugaringEnabled = true` en
  `compileOptions`; al final del archivo agrega:

  ```kotlin
  dependencies {
      coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
  }
  ```

---

## Paso 1: inicializar Firebase

Igual que en el ejercicio 01: **abre `starter/lib/main.dart`** y descomenta los dos bloques `PASO 1`.

## Paso 2: preparar las notificaciones

Con la app abierta, iOS muestra el mensaje si se lo pides una vez. Android necesita el plugin inicializado y un canal:

```dart
await FirebaseMessaging.instance
    .setForegroundNotificationPresentationOptions(alert: true, badge: true, sound: true);

await _localNotifications?.initialize(
  settings: const AndroidInitializationSettings('@mipmap/ic_launcher'),
);
await _localNotifications?.createNotificationChannel(_channel);
```

**Descomenta los dos bloques `PASO 2`**: el canal y el cuerpo de `setUpNotifications()`.

✅ **Verifica**: la app arranca sin errores. En Android, el canal "Notificaciones importantes" aparece en los ajustes de
la app.

---

## Paso 3: escuchar `onMessage` y mostrar la notificación

```dart
FirebaseMessaging.onMessage.listen((message) {
  final notification = message.notification;
  if (notification == null) return;
  _localNotifications?.show(
    id: notification.hashCode,
    title: notification.title,
    body: notification.body,
    notificationDetails: AndroidNotificationDetails(_channel.id, _channel.name),
  );
});
```

**Descomenta los dos bloques `PASO 3`**: la suscripción en `initState()` y el método `_showLocalNotification()`. El
ejercicio trae un test que no necesita Firebase: córrelo con `flutter test`.

✅ **Verifica**: con la app **abierta**, envía un mensaje de prueba al FID que aparece en el log (paso 4 del ejercicio
01). La notificación aparece aunque estés usando la app.

## ✅ Resultado final

Con la app en primer plano, cada mensaje FCM recibido muestra una notificación.
