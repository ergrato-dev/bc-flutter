# Ejercicio 03 — ListView, TextField y Filtrado

> Construirás una lista con buscador: `ListView.builder` + `TextField` + `setState`,
> descomentando código paso a paso. Es el ejercicio más largo de la semana — integra
> casi todo lo visto hasta ahora.

## 🎯 Objetivos

- Renderizar una colección con `ListView.builder` y `ListTile`
- Capturar texto con `TextField` + `TextEditingController`
- Filtrar la lista en tiempo real según el texto ingresado

## 📋 Requisitos

- Ejercicios 01 y 02 completados

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

---

## Paso 1: ListView.builder con datos estáticos

```dart
Expanded(
  child: ListView.builder(
    itemCount: visibleItems.length,
    itemBuilder: (context, index) => ListTile(title: Text(visibleItems[index])),
  ),
)
```

**Abre `starter/lib/main.dart`** y descomenta la sección `PASO 1`. `visibleItems` devuelve por ahora
la lista completa. `Expanded` le da a la lista el alto que sobra en la `Column`.

✅ **Verifica**: debe verse una lista de 6 elementos de ejemplo, con scroll si no caben.

---

## Paso 2: TextField para capturar la búsqueda

```dart
TextField(
  controller: _searchController,
  decoration: const InputDecoration(labelText: 'Buscar', prefixIcon: Icon(Icons.search)),
  onChanged: (value) => setState(() => _query = value),
)
```

**Descomenta las dos partes del `PASO 2`**: la variable `_query` y el `TextField`.

✅ **Verifica**: el buscador aparece sobre la lista. Todavía no filtra: eso llega en el paso 3. El
analizador avisa que `_query` no se usa; el aviso desaparece con el paso siguiente.

---

## Paso 3: Filtrar la lista según `_query`

```dart
return _allItems
    .where((item) => item.toLowerCase().contains(_query.toLowerCase()))
    .toList();
```

**Resuelve el `PASO 3`** en `visibleItems`: borra la línea marcada y descomenta las siguientes.

✅ **Verifica**: al escribir texto que coincide con algún elemento, la lista se reduce en tiempo
real. Si no hay coincidencias, la lista debe quedar vacía (sin errores).

---

## ✅ Resultado final

Una pantalla con buscador funcional sobre una lista de 6 elementos — la misma mecánica que
implementarás en el proyecto de esta semana sobre tu dominio asignado.
