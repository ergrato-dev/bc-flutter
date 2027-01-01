# Ejercicio 01 — Configurar Firebase y Registrar el Dispositivo

> Configura Firebase Cloud Messaging en un proyecto Flutter propio con FlutterFire CLI y obtén
> el FCM token del dispositivo.

## 🎯 Objetivos

- Crear un proyecto de Firebase gratuito y registrar tu app
- Generar `firebase_options.dart` con `flutterfire configure`
- Inicializar Firebase correctamente antes de `runApp()`
- Registrar el dispositivo con `register()` y leer su FID en `onRegistered`

## 📋 Requisitos

- Flutter SDK local configurado, emulador/simulador corriendo
- Cuenta de Google gratuita
- Teoría 01 y 02 de esta semana completadas

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

> ⚠️ No podrás completar el ejercicio hasta tener tu proyecto de Firebase (pasos 0 y 1). Trabaja en un emulador de
> Android **con Google Play**: iOS exige además una cuenta de pago de Apple Developer (teoría 01).

---

## Paso 0: crear tu proyecto de Firebase

1. Entra a [console.firebase.google.com](https://console.firebase.google.com/) y crea un
   proyecto nuevo (Google Analytics es opcional)
2. Dentro del proyecto, no hace falta "Agregar app" manualmente — `flutterfire configure` lo
   hace por ti en el paso siguiente

## Paso 1: FlutterFire CLI

Instala la [Firebase CLI](https://firebase.google.com/docs/cli) y, desde `starter/`:

```bash
firebase login
dart pub global activate flutterfire_cli 1.5.0
flutterfire configure
```

Elige tu proyecto y las plataformas que vayas a probar. Esto genera `lib/firebase_options.dart` y los archivos nativos.
El `.gitignore` del curso ya los excluye: identifican **tu** proyecto y no se suben a un repositorio compartido.

Activa también el registro por FID, que viene desactivado:

- **Android**, en `android/app/src/main/AndroidManifest.xml`, dentro de `<application>`:
  `<meta-data android:name="firebase_messaging_installation_id_enabled" android:value="true"/>`
- **iOS**, en `ios/Runner/Info.plist`: la clave `FirebaseMessagingInstallationIdEnabled` con valor `<true/>`

**Abre `starter/lib/main.dart`** y descomenta los dos bloques `PASO 1`: los imports y `Firebase.initializeApp()`.

✅ **Verifica**: `flutter run` arranca sin excepciones. Si ves `[core/no-app]`, revisa que `Firebase.initializeApp()`
tenga `await` y esté antes de `runApp()`.

---

## Paso 2: escuchar el FID

El FID identifica esta instalación ante FCM. Llega por un stream, así que se escucha **antes** de registrar:

```dart
FirebaseMessaging.instance.onRegistered.listen((fid) {
  if (kDebugMode) debugPrint('FID: $fid');
});
```

**Descomenta el `PASO 2`**, dentro de `initState()`. Se imprime solo en modo debug: con el FID se le puede escribir a
este dispositivo.

---

## Paso 3: pedir el permiso y registrar

```dart
final settings = await FirebaseMessaging.instance.requestPermission();
if (settings.authorizationStatus == AuthorizationStatus.authorized) {
  await FirebaseMessaging.instance.register();
}
```

**Resuelve los dos bloques `PASO 3`**: el método `_register()` y el botón (borra la línea marcada con
`Quita esta línea`). El ejercicio trae un test que no necesita Firebase: córrelo con `flutter test`.

✅ **Verifica**: al presionar el botón y aceptar el permiso, el FID aparece en pantalla y en el log. Cópialo.

---

## Paso 4: enviar un mensaje de prueba (sin escribir código)

1. En [console.firebase.google.com](https://console.firebase.google.com/) abre tu proyecto → **Messaging** → crea una
   campaña de mensajes de notificación
2. Escribe un título y un texto cualquiera
3. Elige **Enviar mensaje de prueba** y pega el FID del paso 3
4. Deja la app en segundo plano y envía: la notificación llega al dispositivo

## ✅ Resultado final

La app inicializa Firebase sin errores, pide el permiso, muestra el FID del dispositivo y recibe una notificación de
prueba enviada desde Firebase Console.
