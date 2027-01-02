# Isolates

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Por qué `async` no evita que se congele la pantalla
- Cómo mover un cálculo con `Isolate.run`
- Cuándo un isolate empeora las cosas

## 📋 Conceptos Clave

### 1. `async` es esperar, no repartir

Dart ejecuta tu código en un solo hilo. `await` sirve para **esperar** algo que hace otro: la red, el disco. Mientras tanto
el hilo queda libre para pintar. Si el trabajo lo hace tu propio código, no hay nadie a quien esperar:

```dart
// ❌ Devuelve un Future, pero el cálculo corre aquí mismo y nada se pinta mientras dura.
Future<Report> load() async => computeReport(sales);
```

![async no crea hilos; Isolate.run sí](../0-assets/03-isolate-run.svg)

### 2. `Isolate.run`

```dart
import 'dart:isolate';

Future<Report> load(List<int> sales) => Isolate.run(() => computeReport(sales));
```

Crea un isolate, ejecuta la función, devuelve el resultado y lo cierra. Si la función lanza un error, lo recibes en el
`await` como cualquier otro. `compute()` es la versión anterior de Flutter y hace lo mismo; la diferencia es que también
compila para la web, donde se ejecuta en el mismo hilo.

Un isolate **no comparte memoria**: recibe una copia de los datos. Por eso no hay carreras ni candados, y por eso una
variable global que cambies allá no cambia acá.

### 3. Qué se puede enviar

Números, textos, listas, mapas, records y objetos tuyos hechos de eso. No se puede enviar lo que está atado al isolate
original: un `BuildContext`, un `State`, un `Socket` o un `Dio`.

Y hay una trampa. Un closure se lleva **todo** lo que puede ver:

```dart
class _ReportState extends State<ReportScreen> {
  final List<int> _sales = [];

  // ❌ _sales es this._sales: el closure captura el State completo.
  // «Invalid argument(s): Illegal argument in isolate message»
  Future<void> _load() async {
    final report = await Isolate.run(() => computeReport(_sales));
  }
}

// ✅ Función de nivel superior: solo ve su parámetro.
Future<Report> loadReport(List<int> sales) => Isolate.run(() => computeReport(sales));
```

### 4. Cuándo conviene

Crear el isolate y copiar los datos también cuesta: unos milisegundos en un teléfono modesto.

| Trabajo | ¿Isolate? |
|---|---|
| Convertir 100 elementos de JSON | No: tarda menos que crear el isolate |
| Convertir varios MB de JSON | Sí |
| Comparar textos de toda una lista | Sí, si en tu medición pasa de un cuadro |
| Esperar una petición de red | No: ya es asíncrono |
| Procesar una foto en Dart | Sí |

`dio` ya decodifica en otro isolate las respuestas JSON grandes. Mide antes de agregar el tuyo.

### 5. El resultado puede llegar tarde

Mientras el isolate calcula, el usuario puede salir de la pantalla:

```dart
final report = await loadReport(sales);
if (!mounted) return;             // en un State
setState(() => _report = report);

if (!isClosed) emit(Loaded(report)); // en un Cubit
```

### 6. Casos de Uso Móvil

Un chat que busca en miles de mensajes guardados, una app bancaria que arma un extracto o una galería que aplica un
filtro: los tres hacen el cálculo fuera del hilo de la interfaz y muestran un indicador que no se detiene.

## ⚠️ Errores Comunes

- **Creer que `Future` significa «en segundo plano»**: no, si el trabajo es tuyo.
- **Mover todo a isolates**: copiar mucho dato puede tardar más que calcularlo.
- **Usar plugins dentro del isolate sin prepararlos**: los *platform channels* exigen configuración adicional.

## 📚 Recursos Adicionales

- [Flutter docs — Concurrencia e isolates](https://docs.flutter.dev/perf/isolates)
- [Dart — Concurrencia](https://dart.dev/language/concurrency)
- [Isolate.run — API](https://api.flutter.dev/flutter/dart-isolate/Isolate/run.html)

## ✅ Checklist de Verificación

- [ ] Puedo explicar por qué un método `async` congela la pantalla
- [ ] Sé qué captura un closure y cómo evitar llevarse el `State`
- [ ] Medí antes de crear un isolate
