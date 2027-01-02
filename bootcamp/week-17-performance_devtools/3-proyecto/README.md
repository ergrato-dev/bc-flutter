# Proyecto Semana 17 — Medir y Mejorar

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Encontrar y corregir cuatro problemas de rendimiento reales de tu app, y demostrar la mejora con números que tomaste tú.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## 🌐 API utilizada

Igual que en las semanas 6-16: `jsonplaceholder.typicode.com` y `dummyjson.com` (`emilys`/`emilyspass`).

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run --profile                      # en un teléfono conectado por USB
```

> ⚠️ El starter trae completa la app de las semanas 10-16 y una función nueva: «Elementos parecidos», al final del detalle.
> Para ejecutarla, configura Firebase y el proyecto nativo como en la semana 14. Para los tests no hace falta.

## 🐳 Validar con Docker

```bash
docker compose run --rm flutter flutter analyze
docker compose run --rm flutter flutter test
```

## 🛠️ Qué debes completar

**Mide antes de tocar el código.** Abre `RENDIMIENTO.md`, describe tu teléfono y llena la columna «Antes». Si corriges
primero, ya no podrás saber cuánto mejoró.

1. **TODO 1** — `item_card.dart`: marcar un favorito reconstruye todas las tarjetas (teoría 03).
2. **TODO 2** — `item_avatar.dart`: la foto de la cámara se decodifica completa para verse en 40 puntos (teoría 04).
3. **TODO 3** — `loading_ring.dart`: el anillo repinta lo que tiene alrededor (teoría 04).
4. **TODO 4** — `find_similar_items.dart`: el cálculo de parecidos detiene la pantalla (teoría 05).
5. **Informe** — llena «Después», escribe las conclusiones y busca **un problema más** que no esté en la lista.

`test/widget_test.dart` comprueba los cuatro TODO. Los demás tests pasan desde el principio y deben seguir pasando. No
modifiques ninguno.

### Cómo tomar un número que sirva

- Modo profile, teléfono real, batería cargada y sin ahorro de energía.
- Repite cada medición tres veces y apunta la del medio.
- Apaga las opciones de *Enhance Tracing* antes de medir.
- Una mejora que no se ve en los números también es un resultado. Escríbelo.

## 💡 Ejemplos de Adaptación por Dominio

- **Concesionario**: fotos grandes de autos en una cuadrícula
- **Biblioteca**: libros parecidos por su reseña
- **Restaurante**: platos parecidos por sus ingredientes

## 🛠️ Entregables

1. TODO 1 a 4 completos, `flutter analyze` y `flutter test` en verde
2. `RENDIMIENTO.md` completo, con una captura de DevTools de antes y otra de después
3. README actualizado con la descripción de tu implementación

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
