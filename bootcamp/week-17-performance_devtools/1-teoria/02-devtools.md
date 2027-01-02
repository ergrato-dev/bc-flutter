# Medir con DevTools

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo abrir DevTools conectado a una app en modo profile
- Cómo leer la gráfica de cuadros y encontrar el culpable
- Qué pestaña responde a cada pregunta

## 📋 Conceptos Clave

### 1. Abrirlo

```bash
flutter run --profile
# La terminal muestra un enlace: «The Flutter DevTools debugger and profiler ... is available at: http://127.0.0.1:...»
```

En VS Code también está en la paleta de comandos: *Flutter: Open DevTools*.

### 2. Una pregunta, una pestaña

| Pregunta | Pestaña |
|---|---|
| ¿Qué cuadros llegaron tarde? | Performance |
| ¿Qué función consume el tiempo? | CPU Profiler |
| ¿Qué ocupa la memoria? ¿Se libera? | Memory |
| ¿Por qué este widget mide esto? | Flutter Inspector |
| ¿Qué peticiones salen y cuánto tardan? | Network |
| ¿Qué pesa dentro del APK? | App Size |

### 3. La gráfica de cuadros

En *Performance*, cada cuadro tiene dos barras: interfaz y raster. Los que pasan del presupuesto salen en rojo.

1. Borra lo grabado.
2. Haz **una** acción en el teléfono, por ejemplo abrir el detalle.
3. Elige el cuadro rojo más alto.
4. Mira cuál de las dos barras es la alta.
5. Abre *Timeline Events* y busca el bloque más ancho.

### 4. Ver nombres de widgets

Por defecto la línea de tiempo solo dice `BUILD`. En *Enhance Tracing* puedes activar:

- **Track widget builds**: un bloque por cada widget reconstruido.
- **Track layouts** y **Track paints**: lo mismo para medir y pintar.

Cada opción agrega trabajo. Actívalas para **encontrar** la causa y apágalas para **medir**.

### 5. Ponerle nombre a tu código

```dart
import 'dart:developer';

final report = Timeline.timeSync('computeReport', () => computeReport(sales));
```

El bloque aparece con ese nombre. Es más claro que adivinar entre cientos de funciones.

### 6. Contar sin DevTools

Durante el desarrollo, esta línea imprime cada widget que se reconstruye:

```dart
debugPrintRebuildDirtyWidgets = true; // solo en debug; no la dejes en el código
```

Y en un test puedes exigir un número. Así una mejora no se pierde en silencio:

```dart
var rebuilt = 0;
debugOnRebuildDirtyWidget = (element, builtOnce) {
  if (element.widget is ItemCard) rebuilt++;
};
await tester.tap(favoriteButton);
await tester.pump();
debugOnRebuildDirtyWidget = null;
expect(rebuilt, 1);
```

Un test cuenta **trabajo**, que es igual en todas las máquinas. El **tiempo** cambia de una a otra: mídelo en un teléfono.

## ⚠️ Errores Comunes

- **Grabar un minuto entero**: graba una acción corta y concreta.
- **Medir con *Track widget builds* activado**: los tiempos salen inflados.
- **Mirar el promedio**: el usuario nota el peor cuadro, no la media.

## 📚 Recursos Adicionales

- [Flutter docs — Vista Performance](https://docs.flutter.dev/tools/devtools/performance)
- [Flutter docs — CPU Profiler](https://docs.flutter.dev/tools/devtools/cpu-profiler)
- [Flutter docs — Medir en un test de integración](https://docs.flutter.dev/cookbook/testing/integration/profiling)

## ✅ Checklist de Verificación

- [ ] Abrí DevTools con mi app en modo profile
- [ ] Encontré el cuadro más lento de una acción y dije qué hilo se pasó
- [ ] Sé qué opciones apagar antes de tomar un número
