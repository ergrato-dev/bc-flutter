# Proyecto Semana 13 — APIs Nativas y Platform Channels

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Agregar captura/selección de foto (`permission_handler` + `image_picker`) al proyecto Clean
Architecture de semanas 10-12 — sin romper la arquitectura ni las animaciones ya existentes.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## 🌐 API utilizada

Igual que semanas 6-12: `jsonplaceholder.typicode.com` para tus datos de dominio,
`dummyjson.com` para login (`emilys`/`emilyspass`). `photoPath` es local y nunca viaja al API
fake (`jsonplaceholder` no tiene ese campo). Ese API tampoco guarda lo que creas: por eso la app conserva en local los
elementos creados y los muestra primero en la lista.

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

Después de `flutter create`, prepara el proyecto nativo (teoría 01) — `flutter create` no lo hace por ti:

- `android/app/src/main/AndroidManifest.xml`, antes de `<application>`:
  `<uses-permission android:name="android.permission.CAMERA"/>`
- `android/app/build.gradle.kts`: cambia `compileSdk = flutter.compileSdkVersion` por `compileSdk = 37`
- `ios/Runner/Info.plist`: `NSCameraUsageDescription` y `NSPhotoLibraryUsageDescription`, con el motivo que verá el
  usuario

> ⚠️ El starter parte de las animaciones de semanas 11-12 ya completas. Esta semana solo agregas la foto.

## 🐳 Validar con Docker

```bash
docker compose run --rm flutter flutter analyze
docker compose run --rm flutter flutter test
```

## 🛠️ Qué debes completar

Tres TODOs en dos archivos:

1. **TODO 1** — `takePhoto()` en `lib/features/items/data/repositories/photo_repository_impl.dart`: consulta el permiso
   de cámara, pídelo si hace falta y abre Ajustes si la denegación es permanente (teoría 01). Con permiso, toma la foto
   y devuelve su ruta (teoría 02).
2. **TODO 2** — `pickFromGallery()` en el mismo archivo: elige una imagen de la galería, sin pedir permisos.
3. **TODO 3** — `lib/features/items/presentation/widgets/photo_picker_field.dart`: conecta los botones y muestra la foto
   elegida. Si el usuario cancela, la ruta es `null`: no es un error y se conserva la foto anterior.

`PhotoRepository`, `CreateItemCubit`, `ItemCard`, `DetailScreen` e `ItemModel` ya están completos: guardan la ruta en
local y muestran la foto, o un ícono si no hay. Adapta los nombres y campos a tu dominio. Los tests de `test/` fallan
al empezar y pasan cuando terminas.

## 🛠️ Entregables

1. App funcional en emulador/simulador iOS y/o Android
2. Foto desde cámara y galería: permiso de cámara verificado, foto visible en `ItemCard` y `DetailScreen`, y
   `flutter analyze` y `flutter test` sin fallos
3. README actualizado con descripción de tu implementación

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
