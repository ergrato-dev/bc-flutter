# 📦 Versiones del Stack — Bootcamp Flutter

Versiones exactas, comprobadas el 2026-12-30. No se cambian a mitad de una cohorte.

> 🚧 **Migración en curso.** Las semanas que ya usan esta tabla están en
> [`scripts/semanas-migradas.txt`](../scripts/semanas-migradas.txt). Las demás conservan versiones anteriores en su
> `pubspec.yaml` y varias no instalan sus dependencias con Flutter 3.50.

## Core

| Tecnología | Versión | Publicada | Notas |
|---|---|---|---|
| Flutter | 3.50.4 | 2026-12-21 | Archivo oficial comprobado con SHA-256 en el `Dockerfile` |
| Dart | 3.14.4 | 2026-12-21 | Viene con Flutter 3.50.4 |
| Imagen base `debian` | trixie-20261218-slim, con digest | 2026-12-20 | |
| Android (solo para `build`) | cmdline-tools 24.0, plataformas 36 y 37.0, build-tools 36.0.0 | cmdline-tools: 2026-12-02 | Etapa `android` del `Dockerfile`; JDK 21 de Debian |
| Docker | 27+ | — | |
| Docker Compose | 2.31+ | — | |

La imagen del curso se construye desde el [`Dockerfile`](../Dockerfile) de la raíz. Hasta diciembre de 2026 se
usaba `ghcr.io/cirruslabs/flutter:stable`: Cirrus Labs dejó de actualizarla en mayo de 2026 y se quedó en
Flutter 3.44.0.

## Paquetes

| Desde | Paquete | Versión | Publicada | Rol |
|---|---|---|---|---|
| S01 | `lints` | 6.1.0 | 2026-01-30 | Reglas de análisis en Dart puro |
| S01 | `test` | 1.34.0 | 2026-12-08 | Tests en Dart puro |
| S02 | `material_ui` | 1.14.0 | 2026-12-14 | Widgets de Material. Desde Flutter 3.50 sustituye a `package:flutter/material.dart` |
| S02 | `cupertino_ui` | 1.1.8 | 2026-12-07 | Widgets de Cupertino, separados del SDK por el mismo cambio |
| S02 | `flutter_lints` | 6.0.0 | 2025-05-27 | Reglas de análisis en Flutter |
| S03 | `go_router` | 18.2.1 | 2026-12-14 | Navegación declarativa |
| S04 | `provider` | 6.1.6 | 2026-12-10 | Gestión de estado local |
| S05 | `flutter_riverpod` | 3.5.0 | 2026-11-06 | Gestor de estado estándar del curso |
| S05 | `riverpod_annotation` | 4.0.8 | 2026-11-06 | Anotaciones `@riverpod` |
| S05 | `riverpod_generator` | 4.0.10 | 2026-11-06 | Generación de providers. Exige la versión exacta de `riverpod_annotation` de esta tabla |
| S05 | `build_runner` | 2.17.2 | 2026-12-16 | Generación de código |
| S06 | `dio` | 5.11.1 | 2026-09-04 | Cliente HTTP |
| S07 | `flutter_form_builder` | 11.0.0 | 2026-08-15 | Formularios |
| S07 | `form_builder_validators` | 11.3.0 | 2026-02-03 | Validadores |
| S08 | `shared_preferences` | 2.5.6 | 2026-10-05 | Clave-valor simple |
| S08 | `hive_ce` | 2.26.2 | 2026-12-22 | NoSQL local. Sustituye a `hive`, sin versión estable en años |
| S08 | `hive_ce_flutter` | 2.6.2 | 2026-12-10 | Integración de `hive_ce` con Flutter |
| S09 | `flutter_secure_storage` | 11.2.0 | 2026-09-16 | Tokens y credenciales. La 11 elimina lo obsoleto de la 10 |
| S10 | `flutter_bloc` | 9.1.4 | 2026-12-16 | Cubit y Bloc |
| S10 | `equatable` | 3.0.0 | 2026-09-15 | Igualdad por valor. La 3 elimina `EquatableMixin` |
| S10 | `get_it` | 9.3.0 | 2026-09-19 | Inyección de dependencias |
| S13 | `permission_handler` | 13.1.1 | 2026-12-07 | Permisos. Exige `compileSdk` 37 |
| S13 | `image_picker` | 1.2.4 | 2026-10-06 | Cámara y galería |
| S13 | `geolocator` | 14.2.0 | 2026-12-07 | Ubicación |
| S14 | `firebase_core` | 5.3.0 | 2026-12-14 | Base de Firebase |
| S14 | `firebase_messaging` | 17.2.0 | 2026-12-14 | Notificaciones push |
| S14 | `flutter_local_notifications` | 23.2.0 | 2026-12-15 | Notificaciones en primer plano |
| S15 | `mocktail` | 1.0.5 | 2026-04-10 | Dobles de prueba |
| S15 | `bloc_test` | 10.0.2 | 2026-12-07 | Pruebas de Cubit y Bloc |
| S16 | `intl` | 0.20.3 | 2026-06-25 | Plurales, fechas y monedas. `flutter_localizations` exige esta serie |

`flutter_test`, `integration_test` y `flutter_localizations` vienen con el SDK y no llevan versión propia.
`sqflite` y `firebase_auth` aparecen solo en la teoría.

El conjunto completo se resolvió en un mismo proyecto con Flutter 3.50.4.

## Política

- **Versión exacta, nunca un rango ni una etiqueta móvil** (`stable`, `latest`, `any`, `^`).
- **Nunca una versión con menos de 7 días.** Los paquetes comprometidos suelen detectarse y retirarse en ese
  plazo. Vale también para las dependencias indirectas del `pubspec.lock`.
- El `pubspec.lock` de cada starter se versiona. `flutter pub get --enforce-lockfile` falla si no coincide.
- Las GitHub Actions se fijan por SHA.

## Cómo actualizar

1. Consulta la fecha en `https://pub.dev/packages/<paquete>/versions` y descarta lo que tenga menos de 7 días.
2. Cambia la versión en los `pubspec.yaml` y corre `flutter pub get`.
3. Corre `python3 -I scripts/revisar_dependencias.py week-NN`: busca avisos en OSV y versiones de menos de 7 días.
4. Corre `./scripts/compilar-starters.sh week-NN` en cada semana afectada.
5. Actualiza esta tabla.

Auditoría completa al inicio de cada cohorte.
