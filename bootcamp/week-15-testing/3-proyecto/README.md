# Proyecto Semana 15 — Testing

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Agregar una suite de tests (unit, widget y de Cubit) al proyecto Clean Architecture de semanas
10-14 — sin romper la arquitectura, las animaciones, la foto ni las notificaciones ya existentes.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## 🌐 API utilizada

Igual que semanas 6-14: `jsonplaceholder.typicode.com` para tus datos de dominio,
`dummyjson.com` para login (`emilys`/`emilyspass`). Ningún test de esta semana debe golpear
estas APIs reales — todo repository queda simulado con `mocktail`.

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

> ⚠️ El starter parte de semanas 10-14 ya completas (Clean Architecture, animaciones, foto,
> push notifications) — esta semana solo agrega tests en `test/`. Para ejecutar la app, configura Firebase y el proyecto nativo como en la semana 14; para los tests no hace falta.

## 🐳 Validar con Docker

```bash
docker compose run --rm flutter flutter analyze
docker compose run --rm flutter flutter test
```

## 🛠️ Qué debes completar

Tres archivos en `test/features/items/`, con la misma ruta que el archivo que prueban en `lib/`. Cada test ya tiene
nombre y un `fail`: reemplázalo por el test que ese nombre describe, con datos de tu dominio.

1. **TODO 1** — `data/repositories/items_repository_impl_test.dart`: con red, sin red y sin cache (teorías 01 y 02).
2. **TODO 2** — `presentation/cubit/create_item_cubit_test.dart`: éxito y fallo, con `blocTest` (teoría 04).
3. **TODO 3** — `presentation/widgets/item_card_test.dart`: contenido y botón de favorito (teoría 03).

`test/widget_test.dart` comprueba que no rompiste lo de la semana 14. No lo modifiques.

### Comprueba que tus tests sirven

Un test que nunca falla no prueba nada. Introduce cada error en `lib/features/items/`, corre `flutter test`, confirma que
falla y deshaz el cambio:

| Archivo | Error a introducir | Debe fallar |
|---|---|---|
| `data/repositories/items_repository_impl.dart` | Borra la línea `await _local.cacheItems(items);` | TODO 1 |
| `presentation/cubit/create_item_cubit.dart` | En el `catch`, emite `CreateItemSuccess` | TODO 2 |
| `presentation/widgets/item_card.dart` | Borra la línea que llama a `toggle` | TODO 3 |

## 🛠️ Entregables

1. App funcional en emulador/simulador iOS y/o Android
2. Los tres archivos de test completados, `flutter analyze` y `flutter test` en verde (toda la suite, no solo los
   nuevos)
3. README actualizado con descripción de tu implementación

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
