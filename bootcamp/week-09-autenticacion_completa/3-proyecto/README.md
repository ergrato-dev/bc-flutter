# Proyecto Semana 09 — Autenticación Completa

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Agregar login/logout al proyecto de semana 8: autenticación con JWT contra una API real, token
guardado de forma segura, y toda la app protegida por un guard de rutas.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## 🌐 API utilizada

El login usa `https://dummyjson.com` (independiente de `jsonplaceholder.typicode.com`, usada
para tus datos de dominio) — usuario de prueba `emilys`, contraseña `emilyspass`. Ver teoría 02.

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
dart run build_runner build
flutter run
```

> ⚠️ **Cada vez que modifiques un provider** (`@riverpod`), vuelve a correr
> `dart run build_runner build` antes de `flutter run`.

## 🐳 Validar con Docker

```bash
docker compose run --rm flutter dart run build_runner build
docker compose run --rm flutter flutter analyze
docker compose run --rm flutter flutter test
```

## 🛠️ Qué debes completar

1. `lib/providers/auth_provider.dart` — en `_save()`, guarda los dos tokens en `flutter_secure_storage`; en
   `logout()`, bórralos y limpia el cache de semana 8 (favoritos e items) — ver teoría 03 y 06.
2. `lib/services/auth_interceptor.dart` — en `onRequest()`, agrega el token solo a las peticiones dirigidas a
   `host`; en `onError()`, ante un `401` renueva la sesión y repite la petición una vez — ver teoría 04.

Para comprobar el interceptor en la app, abre la pestaña "Acerca de": cuando funcione, dirá "Sesión de Emily".

## 🛠️ Entregables

1. App funcional en emulador/simulador iOS y/o Android
2. Login/logout funcionando, con el guard de rutas redirigiendo automáticamente
3. `flutter analyze` sin errores y `flutter test` pasando (los tests de `test/` fallan hasta que completes
   los TODOs; no los modifiques)
4. README actualizado con descripción de tu implementación

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
