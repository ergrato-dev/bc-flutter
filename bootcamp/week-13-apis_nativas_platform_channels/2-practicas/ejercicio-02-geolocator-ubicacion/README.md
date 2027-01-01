# Ejercicio 02 — geolocator: Ubicación Actual

> Obtendrás la posición actual del dispositivo con `geolocator`, manejando su propia API de
> permisos (distinta a `permission_handler`) y verificando que el servicio de ubicación esté
> activo, descomentando código paso a paso.

## 🎯 Objetivos

- Verificar y solicitar permiso de ubicación con `Geolocator.checkPermission`/`requestPermission`
- Verificar que el servicio de ubicación del dispositivo esté activo
- Obtener la posición actual con `getCurrentPosition` y mostrar latitud/longitud

## 📋 Requisitos

- SDK de Flutter local configurado con emulador/simulador corriendo (el emulador simula una
  ubicación por defecto — no necesitas GPS real para este ejercicio)

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

Después de `flutter create`, declara el permiso en el proyecto nativo (teoría 03):

- `android/app/src/main/AndroidManifest.xml`, antes de `<application>`:
  `<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>`. Basta la aproximada: el ejercicio pide
  precisión media
- `ios/Runner/Info.plist`: la clave `NSLocationWhenInUseUsageDescription` con el motivo que verá el usuario

---

## Paso 1: permiso de ubicación (API propia de geolocator)

```dart
Future<bool> _ensurePermission() async {
  var permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
  }
  return permission == LocationPermission.always || permission == LocationPermission.whileInUse;
}
```

**Abre `starter/lib/main.dart`** y descomenta los dos bloques `PASO 1`: el `import` y el método.

---

## Paso 2: verificar que el servicio de ubicación esté activo

```dart
Future<bool> _ensureServiceEnabled() => Geolocator.isLocationServiceEnabled();
```

**Descomenta la sección `PASO 2`**.

---

## Paso 3: obtener la posición actual

```dart
Future<String> _readLocation() async {
  if (!await _ensurePermission()) return 'Permiso de ubicación denegado';
  if (!await _ensureServiceEnabled()) return 'Activa la ubicación del dispositivo';
  final position = await Geolocator.getCurrentPosition(
    locationSettings: const LocationSettings(accuracy: LocationAccuracy.medium),
  );
  return 'lat: ${position.latitude}, lng: ${position.longitude}';
}

Future<void> _getLocation() async {
  final status = await _readLocation();
  if (!mounted) return;
  setState(() => _status = status);
}
```

**Resuelve los dos bloques `PASO 3`**: los métodos y el botón "Obtener ubicación" (borra la línea marcada con
`Quita esta línea`). El ejercicio trae un test: córrelo con `flutter test`.

✅ **Verifica**: presiona el botón — la primera vez, aparece el diálogo nativo de permiso de
ubicación; al concederlo, el texto muestra la latitud/longitud simulada del emulador.

---

## ✅ Resultado final

El mismo patrón check → request → actuar del ejercicio 01, aplicado a la API propia de
`geolocator` — reconocer que es el mismo patrón, con un enum distinto, es la lección central de
esta semana.
