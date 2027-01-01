# Proyecto Semana 14 — Push Notifications

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Agregar notificaciones push (`firebase_messaging` + `flutter_local_notifications`) al proyecto
Clean Architecture de semanas 10-13 — sin romper la arquitectura, las animaciones ni la foto ya
existentes.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## 🌐 API utilizada

Igual que semanas 6-13: `jsonplaceholder.typicode.com` para tus datos de dominio,
`dummyjson.com` para login (`emilys`/`emilyspass`). Las notificaciones son independientes de
esa API — vienen de tu propio proyecto de Firebase.

## 🔥 Configura tu proyecto de Firebase

Necesitas tu propio proyecto gratuito antes de correr esta semana:

```bash
firebase login   # requiere la Firebase CLI: https://firebase.google.com/docs/cli
dart pub global activate flutterfire_cli 1.5.0
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutterfire configure
```

Esto genera `lib/firebase_options.dart` y los archivos nativos. El `.gitignore` del curso ya los excluye: no los subas
a tu repositorio. Ver teoría 01.

Después ajusta el proyecto nativo:

- **Android**, en `android/app/src/main/AndroidManifest.xml`, dentro de `<application>`:
  `<meta-data android:name="firebase_messaging_installation_id_enabled" android:value="true"/>`
- **iOS**, en `ios/Runner/Info.plist`: la clave `FirebaseMessagingInstallationIdEnabled` con valor `<true/>`
- Los permisos de cámara y fotos de la semana 13, en los mismos archivos
- `android/app/build.gradle.kts`, que `flutter_local_notifications` exige: dentro de `android { }` cambia
  `compileSdk = flutter.compileSdkVersion` por `compileSdk = 37` y agrega `isCoreLibraryDesugaringEnabled = true` en
  `compileOptions`; al final del archivo agrega:

  ```kotlin
  dependencies {
      coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
  }
  ```

## 🚀 Cómo ejecutar

```bash
cd starter
flutter pub get
flutter run
```

> ⚠️ El starter parte de la foto (semana 13) y las animaciones (semanas 11-12) ya completas —
> esta semana no las toca, solo agrega notificaciones push nuevas.

## 🐳 Validar con Docker

```bash
docker compose run --rm flutter flutter analyze
docker compose run --rm flutter flutter test
```

## 🛠️ Qué debes completar

1. **TODO 1** — `lib/main.dart`: inicializa Firebase con tus opciones (teoría 01).

Los demás están en `lib/features/notifications/data/repositories/notification_repository_impl.dart`:

2. **TODO 2** — `ensurePermission()`: pide el permiso y, si lo conceden, registra el dispositivo (teorías 02 y 04).
3. **TODO 3** — `initialize()`, mensajes con la app abierta: imprime el FID solo en modo debug, muestra el mensaje en
   iOS y crea el canal y la notificación local en Android (teorías 02 y 03).
4. **TODO 4** — `initialize()`, toques: emite por `_routes` la ruta al tocar la notificación local, una en background o
   la que arrancó la app (teoría 05).

`AuthCubit` (pide el permiso tras el login), `openNotificationRoutes()` en `app_router.dart` (navega cuando ya hay
sesión) y la inyección de dependencias ya están completos. Los tests de `test/` fallan al empezar y pasan cuando
terminas. No necesitan tu proyecto de Firebase: simulan el lado nativo. El TODO 1 lo compruebas ejecutando la app.

## 🛠️ Entregables

1. App funcional en emulador/simulador iOS y/o Android, con tu propio proyecto de Firebase
2. Notificación visible en foreground; tocarla abre el elemento correcto con la app abierta, en background o cerrada
3. `flutter analyze` y `flutter test` sin fallos
4. README actualizado con descripción de tu implementación

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
