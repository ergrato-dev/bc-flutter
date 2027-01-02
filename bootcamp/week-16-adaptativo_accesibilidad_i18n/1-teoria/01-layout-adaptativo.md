# Layout Adaptativo

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- La diferencia entre una interfaz responsiva y una adaptativa
- Cuándo medir con `MediaQuery.sizeOf` y cuándo con `LayoutBuilder`
- Qué son las clases de ancho y por qué no se pregunta por el tipo de aparato

## 📋 Conceptos Clave

### 1. Responsiva y adaptativa

- **Responsiva**: los mismos elementos se acomodan al espacio. Una lista de una columna pasa a tres.
- **Adaptativa**: cambian los elementos. La barra inferior pasa a ser lateral y el detalle deja de ser otra pantalla.

Una app completa necesita las dos. Quien viene de la web ya conoce la idea: las clases de ancho hacen el papel de los
breakpoints de CSS.

### 2. Por qué no basta con el teléfono vertical

La ventana de tu app no siempre mide lo que mide la pantalla: hay tabletas, plegables, pantalla dividida y ventanas
flotantes. Además, desde Android 16 (API 36), el sistema **ignora el bloqueo de orientación** en pantallas con un ancho
mínimo de 600 dp o más. Desde Android 17 (API 37) ya no se puede pedir una excepción. Bloquear la app en vertical dejó
de ser una salida en esos aparatos.

### 3. Clases de ancho

![La misma app en tres anchos de ventana](../0-assets/01-clases-de-ancho.svg)

| Clase | Ancho de la ventana | Ejemplo | Disposición habitual |
|---|---|---|---|
| Compacta | menos de 600 dp | Teléfono vertical | Barra inferior, una columna |
| Media | 600 a 839 dp | Tableta vertical, plegable abierto | Navegación lateral, varias columnas |
| Expandida | 840 dp o más | Tableta horizontal | Navegación lateral, lista y detalle |

```dart
enum WindowSize {
  compact,
  medium,
  expanded;

  static WindowSize fromWidth(double width) {
    if (width >= 840) return WindowSize.expanded;
    if (width >= 600) return WindowSize.medium;
    return WindowSize.compact;
  }
}
```

Un solo lugar define los límites. Repartir `600` por diez archivos hace imposible cambiarlos.

### 4. `MediaQuery.sizeOf`: la ventana completa

```dart
final windowSize = WindowSize.fromWidth(MediaQuery.sizeOf(context).width);
```

Sirve para decisiones de toda la pantalla, como el tipo de navegación. Usa `sizeOf` y no `MediaQuery.of(context).size`:
`of` reconstruye el widget cuando cambia cualquier dato de `MediaQuery`, por ejemplo al abrir el teclado. `sizeOf` solo lo
hace cuando cambia el tamaño.

### 5. `LayoutBuilder`: el espacio que te dieron

```dart
LayoutBuilder(
  builder: (context, constraints) {
    if (constraints.maxWidth >= 720) return const ListAndDetail();
    return const ItemList();
  },
)
```

Un widget reutilizable mide su propio espacio. Si al lado hay una navegación lateral de 80 dp, la ventana tiene 800 pero
tu widget solo dispone de 720, y ese es el dato que le importa.

### 6. Tantas columnas como quepan

```dart
GridView.builder(
  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 360,
    mainAxisExtent: 80 * MediaQuery.textScalerOf(context).scale(16) / 16,
  ),
  itemBuilder: (context, index) => ItemCard(item: items[index]),
)
```

Se fija el ancho máximo de cada tarjeta y Flutter calcula las columnas. No hace falta un `if` por tamaño. La altura se
multiplica por la escala de texto: si queda fija, la letra grande se corta (teoría 04).

## ⚠️ Errores Comunes

- **Preguntar «¿es tableta?»**: una tableta con la pantalla dividida tiene una ventana compacta. Decide por el ancho.
- **Usar `Platform.isAndroid` para la disposición**: la plataforma no dice nada del espacio disponible.
- **Estirar la pantalla del teléfono**: una línea de texto de 1200 dp no se puede leer. Limita el ancho con
  `ConstrainedBox(constraints: BoxConstraints(maxWidth: 600))`.

## 📚 Recursos Adicionales

- [Flutter docs — Adaptive and responsive design](https://docs.flutter.dev/ui/adaptive-responsive)
- [Flutter docs — Large screen devices](https://docs.flutter.dev/ui/adaptive-responsive/large-screens)
- [Android 16 — Orientación en pantallas grandes](https://developer.android.com/about/versions/16/behavior-changes-16)

## ✅ Checklist de Verificación

- [ ] Puedo explicar por qué se decide por el ancho de la ventana y no por el aparato
- [ ] Sé cuándo usar `MediaQuery.sizeOf` y cuándo `LayoutBuilder`
- [ ] Mi cuadrícula calcula las columnas sin un `if` por tamaño
