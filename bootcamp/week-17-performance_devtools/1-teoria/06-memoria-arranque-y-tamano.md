# Memoria, Arranque y Tamaño

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo reconocer una fuga de memoria
- Qué retrasa la primera pantalla
- Cómo saber qué pesa dentro de tu app

## 📋 Conceptos Clave

### 1. Fugas de memoria

Dart libera lo que nadie usa. Una fuga aparece cuando algo que vive mucho guarda una referencia a algo que ya debería
haber muerto. En Flutter casi siempre es un `dispose()` que falta:

| Recurso | Cómo se libera |
|---|---|
| `AnimationController`, `TextEditingController`, `ScrollController` | `dispose()` |
| `StreamSubscription` | `cancel()` |
| `Timer.periodic` | `cancel()` |
| `Cubit` creado a mano | `close()`; `BlocProvider(create:)` lo hace por ti |

**Cómo encontrarla**: en la pestaña *Memory*, toma una captura (*Diff Snapshots*), entra y sal diez veces de una pantalla,
fuerza la recolección (*GC*) y toma otra. Si hay diez `_DetailScreenState` vivos, hay una fuga.

Si la memoria llega al límite, Android cierra la app sin aviso. El usuario lo ve como un fallo.

### 2. Arranque

Desde que el usuario toca el icono hasta que ve algo útil. Google Play considera lento un arranque en frío de 5 segundos
o más, y tu meta debería estar muy por debajo.

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Todo lo que esperes aquí retrasa la primera pantalla.
  await Hive.initFlutter();
  runApp(const MyApp());
}
```

- Espera antes de `runApp()` solo lo que la primera pantalla necesita.
- Lo que no dependa de otra cosa, en paralelo: `await (loadPrefs(), openBox()).wait`.
- El resto, después del primer cuadro: `WidgetsBinding.instance.addPostFrameCallback`.

Para medirlo, `flutter run --profile --trace-startup` guarda los tiempos en `build/start_up_info.json`. La línea útil es
`timeToFirstFrameMicros`.

### 3. Tamaño

Una app pesada se descarga menos, sobre todo con datos móviles.

```bash
flutter build apk --analyze-size --target-platform android-arm64
```

La terminal muestra un resumen por paquete y guarda un JSON que se abre en la pestaña *App Size* de DevTools. Con dos
archivos, esa misma pestaña muestra qué creció entre una versión y otra.

| Qué suele pesar | Qué hacer |
|---|---|
| Imágenes en `assets/` | Usar WebP y el tamaño que de verdad se muestra |
| Fuentes completas | Incluir solo los pesos que usas |
| Paquetes que ya no usas | Quitarlos de `pubspec.yaml` |
| Las tres arquitecturas en un APK | Publicar un App Bundle (semana 19) |

Los iconos de Material no preocupan: al compilar en release, Flutter deja solo los que aparecen en tu código.

### 4. Cuándo parar

Un cuadro de 6 ms en una pantalla de 60 Hz no mejora si lo bajas a 4: nadie lo nota y el código queda más complejo. Para
cuando cumplas el presupuesto en el teléfono más lento que te importa.

## ⚠️ Errores Comunes

- **Comparar un APK de debug con uno de release**: el primero pesa varias veces más.
- **Cargar todo antes de `runApp()`**: el usuario mira una pantalla vacía.
- **Crear un `Cubit` con `BlocProvider.value`**: ese constructor no lo cierra.

## 📚 Recursos Adicionales

- [Flutter docs — Pestaña Memory](https://docs.flutter.dev/tools/devtools/memory)
- [Flutter docs — Tamaño de la app](https://docs.flutter.dev/perf/app-size)
- [Android vitals](https://developer.android.com/google/play/vitals)

## ✅ Checklist de Verificación

- [ ] Cada controlador y suscripción de mi app se libera
- [ ] Puedo justificar cada `await` anterior a `runApp()`
- [ ] Sé qué paquete ocupa más en mi APK
