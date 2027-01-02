# Listas, Imágenes y Pintura

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Por qué `ListView.builder` soporta mil elementos y `ListView(children:)` no
- Cuánta memoria ocupa una foto y cómo reducirla
- Cuándo sirve un `RepaintBoundary`

## 📋 Conceptos Clave

### 1. Construir solo lo visible

```dart
// ❌ Crea los mil widgets antes de pintar el primero.
ListView(children: [for (final item in items) ItemCard(item: item)])

// ✅ Crea una tarjeta cuando está por aparecer.
ListView.builder(
  itemCount: items.length,
  itemExtent: 72,
  itemBuilder: (context, index) => ItemCard(item: items[index]),
)
```

`itemExtent` dice cuánto mide cada fila. Con ese dato, saltar al elemento 800 no exige medir los 799 anteriores. Úsalo solo
si todas miden igual, y recuerda la letra grande de la semana 16.

Una lista dentro de otra con `shrinkWrap: true` pierde la ventaja: construye todo para saber cuánto mide. Usa un
`CustomScrollView` con `SliverList`.

### 2. Lo que pesa una imagen

El archivo puede pesar 2 MB, pero en memoria se guarda sin comprimir: ancho por alto por 4 bytes.

| Foto | Se muestra en | En memoria |
|---|---|---|
| 4000 x 3000 original | avatar de 40 puntos | 46 MB |
| Decodificada a 120 x 90 | avatar de 40 puntos, pantalla de 3x | 42 KB |

```dart
// Con Image:
Image.file(file, width: 56, cacheWidth: (56 * MediaQuery.devicePixelRatioOf(context)).round());

// Con un widget que pide un ImageProvider, como CircleAvatar:
CircleAvatar(
  backgroundImage: ResizeImage(FileImage(file), width: pixels),
);
```

Da **solo el ancho**, o solo el alto: el otro se calcula y la foto no se deforma. El ancho va en píxeles reales, y por eso se
multiplica por `devicePixelRatio`. Si pides menos, se ve borrosa.

La caché de imágenes de Flutter guarda hasta 100 MB. Tres fotos de cámara sin reducir la llenan, y desde ahí cada
desplazamiento vuelve a decodificar.

### 3. Aislar lo que se repinta

Los widgets comparten capas. Si uno anima, se repinta toda su capa, aunque lo demás no cambie.

```dart
RepaintBoundary(child: LoadingRing())
```

`RepaintBoundary` le da una capa propia. Las filas de `ListView` ya tienen el suyo. No lo pongas en todas partes: cada capa
ocupa memoria de la GPU. Sirve cuando algo pequeño se mueve al lado de algo costoso y quieto.

### 4. `shouldRepaint`

```dart
@override
bool shouldRepaint(_RingPainter oldDelegate) =>
    oldDelegate.animation != animation || oldDelegate.color != color;
```

Devolver siempre `true` repinta con cada reconstrucción. Devolver siempre `false` deja el dibujo viejo cuando cambia un dato.
Compara los campos que usa `paint()`.

### 5. Efectos que cuestan en el raster

| Efecto | Alternativa más barata |
|---|---|
| `Opacity` alrededor de un árbol grande | Un color con transparencia, o `FadeTransition` si se anima |
| `ClipRRect` en cada fila | `BoxDecoration(borderRadius: …)` |
| `BackdropFilter` (desenfoque) en una lista | Un color sólido |

Ninguno está prohibido. Búscalos si la barra de raster es la alta.

## ⚠️ Errores Comunes

- **`cacheWidth` sin `devicePixelRatio`**: la foto se ve borrosa en pantallas buenas.
- **Dar ancho y alto a `ResizeImage`**: deforma la foto si no tienen la misma proporción.
- **`RepaintBoundary` por si acaso**: más memoria y ninguna mejora.

## 📚 Recursos Adicionales

- [ResizeImage — API](https://api.flutter.dev/flutter/painting/ResizeImage-class.html)
- [RepaintBoundary — API](https://api.flutter.dev/flutter/widgets/RepaintBoundary-class.html)
- [Flutter docs — Rendimiento del pintado](https://docs.flutter.dev/perf/rendering-performance)

## ✅ Checklist de Verificación

- [ ] Ninguna lista larga usa `children:` ni `shrinkWrap`
- [ ] Sé calcular cuánta memoria ocupa una foto
- [ ] Puedo explicar qué aísla cada `RepaintBoundary` de mi app
