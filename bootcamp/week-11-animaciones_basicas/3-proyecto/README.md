# Proyecto Semana 11 — Animaciones Básicas

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Agregar `Hero`, `AnimatedContainer` y `AnimatedSwitcher` al proyecto Clean Architecture de
semana 10 — sin romper la arquitectura ni cambiar de gestor de estado (sigue siendo Bloc/Cubit;
el estado "vigente" del temario vuelve a Riverpod para material *nuevo*, no implica migrar de
nuevo un proyecto que ya usa Cubit).

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## 🌐 API utilizada

Igual que semanas 6-10: `jsonplaceholder.typicode.com` para tus datos de dominio,
`dummyjson.com` para login (`emilys`/`emilyspass`).

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

> ⚠️ El starter parte de la migración de semana 10 ya terminada (`ItemsCubit`, `CreateItemCubit`
> y `AuthCubit` completos) — las animaciones **no** tocan `domain/` ni `data/`, solo
> `presentation/`.

## 🐳 Validar con Docker

```bash
docker compose run --rm flutter flutter analyze
docker compose run --rm flutter flutter test
```

## 🛠️ Qué debes completar

1. `lib/features/items/presentation/widgets/item_card.dart` — `Hero` en el `leading` (TODO 1) y
   `AnimatedContainer` en el fondo del botón de favorito (TODO 2).
2. `lib/features/items/presentation/screens/detail_screen.dart` — Hero con el mismo `tag` que
   `item_card.dart`.
3. `lib/features/items/presentation/screens/home_screen.dart` — `AnimatedSwitcher` envolviendo
   el `switch` de loading/error/loaded, con una `ValueKey` por rama.

Las duraciones y curvas salen de `lib/core/theme/app_motion.dart`, que ya está completo (teoría 03).

> ⚠️ Igual que en semana 10, adapta a tu dominio `Item`, `ItemModel`, `CreateItemScreen` y `AboutScreen`: puedes
> traer los tuyos.

## 🛠️ Entregables

1. App funcional en emulador/simulador iOS y/o Android
2. `Hero` funcional entre la lista y el detalle, sin romper la navegación de `go_router`
3. `flutter analyze` sin errores y `flutter test` pasando (los tests de `test/` fallan hasta que completes
   los TODOs; no los modifiques)
4. README actualizado con descripción de tu implementación

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
