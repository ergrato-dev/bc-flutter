# Ejercicio 01 — permission_handler: Permiso de Cámara

> Implementarás el ciclo completo de un permiso — verificar, solicitar, y manejar la denegación
> permanente — usando `permission_handler` sobre el permiso de cámara, descomentando código paso
> a paso.

## 🎯 Objetivos

- Verificar el estado de un permiso con `Permission.camera.status`
- Solicitarlo con `.request()` y reaccionar a cada `PermissionStatus`
- Redirigir a Ajustes con `openAppSettings()` cuando el estado es `permanentlyDenied`

## 📋 Requisitos

- SDK de Flutter local configurado con emulador/simulador corriendo
- Dispositivo/emulador real — el permiso de cámara no tiene sentido en Chrome/desktop

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

Después de `flutter create`, prepara el proyecto nativo (teoría 01):

- `android/app/src/main/AndroidManifest.xml`, antes de `<application>`:
  `<uses-permission android:name="android.permission.CAMERA"/>`
- `android/app/build.gradle.kts`: cambia `compileSdk = flutter.compileSdkVersion` por `compileSdk = 37`
- `ios/Runner/Info.plist`: la clave `NSCameraUsageDescription` con el motivo que verá el usuario

---

## Paso 1: verificar el estado sin pedirlo

```dart
Future<void> _checkStatus() async {
  final status = await Permission.camera.status;
  if (!mounted) return;
  setState(() => _status = status);
}
```

**Abre `starter/lib/main.dart`** y resuelve los dos bloques `PASO 1`: descomenta el método y conéctalo al botón
"Verificar estado" (borra la línea marcada con `Quita esta línea`).

✅ **Verifica**: al presionar el botón, el texto muestra `PermissionStatus.denied` (o el estado
actual) sin que aparezca ningún diálogo — `.status` solo consulta.

---

## Paso 2: solicitar el permiso

```dart
Future<void> _requestPermission() async {
  final status = await Permission.camera.request();
  if (!mounted) return;
  setState(() => _status = status);
}
```

**Resuelve los dos bloques `PASO 2`** igual: el método y el botón "Solicitar permiso".

✅ **Verifica**: la primera vez, aparece el diálogo nativo del sistema. Si concedes, el texto
cambia a `PermissionStatus.granted`.

---

## Paso 3: manejar permanentlyDenied con openAppSettings

```dart
if (_status?.isPermanentlyDenied ?? false)
  const ElevatedButton(onPressed: openAppSettings, child: Text('Abrir Ajustes')),
```

**Descomenta la sección `PASO 3`**: un segundo botón que solo aparece cuando pedir el permiso ya no sirve. El ejercicio
trae un test: córrelo con `flutter test`.

✅ **Verifica**: deniega el permiso (en Android, dos veces seguidas). Aparece "Abrir Ajustes" — presionarlo te lleva a
la pantalla de ajustes de la app, porque `.request()` ya no muestra el diálogo del sistema en ese estado.

---

## ✅ Resultado final

El ciclo completo de un permiso — verificar, solicitar, y el camino de escape cuando el usuario lo
denegó permanentemente — el mismo patrón que usarás para la foto de tu dominio en el proyecto de
esta semana.
