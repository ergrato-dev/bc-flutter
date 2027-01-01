# Ejercicio 02 — Hive/hive_ce CRUD Local

> Construirás una lista de notas persistida con un `Box` de Hive, con la UI actualizándose sola
> vía `box.listenable()`, descomentando código paso a paso.

## 🎯 Objetivos

- Abrir un `Box` con `Hive.initFlutter()` + `Hive.openBox()`
- Agregar y eliminar valores de un `Box` (`box.add()`, `box.deleteAt()`)
- Reconstruir la UI automáticamente al cambiar el `Box` con `ValueListenableBuilder` +
  `box.listenable()`

## 📋 Requisitos

- Ejercicio 01 completado
- SDK de Flutter local configurado con emulador/simulador corriendo

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

---

## Paso 1: Hive.initFlutter() + Hive.openBox()

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final notesBox = await Hive.openBox<String>('notes');
  runApp(MyApp(notesBox: notesBox));
}
```

**Abre `starter/lib/main.dart`** y resuelve el `PASO 1`, dentro de `main()`: descomenta las cuatro líneas y borra
la marcada con `Quita esta línea`. `MyApp` y `HomeScreen` ya reciben `notesBox` en su constructor.

> 🧪 `flutter test` comprueba la práctica: falla hasta que completes todos los pasos.

---

## Paso 2: agregar una nota con box.add()

```dart
void _addNote(String text) {
  if (text.trim().isEmpty) return;
  widget.notesBox.add(text.trim());
  _controller.clear();
}
```

**Descomenta el `PASO 2`**, dentro de `_addNote()`, que ya está conectado al botón "+" junto al `TextField`.

`box.add()` asigna una clave numérica autoincremental — no necesitas generarla tú.

✅ **Verifica**: al escribir una nota y presionar "+", el campo de texto se limpia.

---

## Paso 3: lista reactiva con box.listenable() + eliminar

```dart
ValueListenableBuilder(
  valueListenable: widget.notesBox.listenable(),
  builder: (context, box, _) {
    return ListView.builder(
      itemCount: box.length,
      itemBuilder: (context, index) => ListTile(
        title: Text(box.getAt(index) ?? ''),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          onPressed: () => box.deleteAt(index),
        ),
      ),
    );
  },
)
```

**Resuelve el `PASO 3`**: descomenta la lista y borra la línea del `Placeholder`, marcada con `Quita esta línea`.

`box.listenable()` es un `ValueListenable` — `ValueListenableBuilder` reconstruye la lista solo
cuando el contenido del Box cambia, sin necesitar `setState()` manual en `_addNote()` ni en la
eliminación.

✅ **Verifica**: agrega 2-3 notas, elimina una con el ícono de basura, y haz un **hot restart**
— las notas restantes deben seguir ahí.

---

## ✅ Resultado final

Una lista de notas persistida en un `Box` de Hive, con la UI reaccionando automáticamente a los
cambios — la base del cache que construirás en el ejercicio 03 combinando Hive con Dio.
