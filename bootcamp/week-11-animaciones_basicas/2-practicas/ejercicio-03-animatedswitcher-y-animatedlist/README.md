# Ejercicio 03 — AnimatedSwitcher y AnimatedList

> Animarás dos cosas independientes: el cambio entre estados de carga/error/listo con
> `AnimatedSwitcher`, y las altas/bajas de una lista de favoritos con `AnimatedList`,
> descomentando código paso a paso.

## 🎯 Objetivos

- Animar el reemplazo de un widget por otro completamente distinto con `AnimatedSwitcher`
- Usar una `ValueKey` única por rama para que Flutter detecte el cambio
- Animar la inserción y eliminación de elementos de una lista con `AnimatedList`

## 📋 Requisitos

- SDK de Flutter local configurado con emulador/simulador corriendo

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

---

## Paso 1: AnimatedSwitcher con key por estado

```dart
AnimatedSwitcher(
  duration: const Duration(milliseconds: 300),
  child: switch (_state) {
    ViewState.loading => const CircularProgressIndicator(key: ValueKey('loading')),
    ViewState.error => const Text('Error al cargar', key: ValueKey('error')),
    ViewState.loaded => const Icon(Icons.check_circle, size: 48, key: ValueKey('loaded')),
  },
)
```

**Abre `starter/lib/main.dart`** y descomenta los dos bloques `PASO 1`: la apertura y el cierre del
`AnimatedSwitcher` que envuelve el `switch`. Las ramas ya traen su `ValueKey`.

✅ **Verifica**: al presionar los botones "Cargando"/"Error"/"Listo", el widget anterior se
desvanece y el nuevo aparece con un fundido — no hay salto instantáneo.

---

## Paso 2: lista de favoritos con AnimatedList

```dart
final _listKey = GlobalKey<AnimatedListState>();

// ...

AnimatedList(
  key: _listKey,
  initialItemCount: _favorites.length,
  itemBuilder: (context, index, animation) => SizeTransition(
    sizeFactor: animation,
    child: ListTile(title: Text(_favorites[index]), /* botón de quitar */),
  ),
)
```

**Resuelve los dos bloques `PASO 2`**: descomenta el campo `_listKey` y, en la lista, borra las tres líneas marcadas
con `Quita esta línea` y descomenta el `AnimatedList` (apertura y cierre).

> ⚠️ Haz el paso 3 antes de probar los botones: con `AnimatedList`, cambiar `_favorites` sin avisar a la lista la
> desincroniza.

---

## Paso 3: insertar y eliminar con animación

```dart
void _addFavorite(String name) {
  _favorites.add(name);
  _listKey.currentState?.insertItem(_favorites.length - 1);
}

void _removeFavorite(int index) {
  final removed = _favorites.removeAt(index);
  _listKey.currentState?.removeItem(
    index,
    (context, animation) => SizeTransition(
      sizeFactor: animation,
      child: ListTile(title: Text(removed)),
    ),
  );
}
```

**Resuelve los tres bloques `PASO 3`**: descomenta los dos métodos y cambia el `onPressed` de cada botón por el que
los llama. El ejercicio trae un test: córrelo con `flutter test`.

✅ **Verifica**: agregar un favorito lo desliza hacia adentro creciendo desde altura cero;
quitarlo lo colapsa antes de desaparecer. Si modificaras `_favorites` directamente con
`setState(() => _favorites.add(...))` sin llamar `insertItem`, la lista visual quedaría
desincronizada con los datos — por eso `_listKey.currentState` siempre acompaña al cambio de la
lista real.

---

## ✅ Resultado final

Una pantalla con dos animaciones independientes: transición de estado con `AnimatedSwitcher` y
altas/bajas animadas con `AnimatedList` — la base para el estado de carga y la lista de
favoritos del proyecto de esta semana.
