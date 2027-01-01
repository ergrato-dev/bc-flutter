# Ejercicio 02 — Layout con Row, Column y Expanded

> Construirás una tarjeta de producto/elemento combinando `Row`, `Column`, `Expanded` y
> `Container`, descomentando código paso a paso.

## 🎯 Objetivos

- Combinar `Row` y `Column` para armar un layout de tarjeta
- Usar `Expanded` para que el texto ocupe el espacio disponible sin desbordar
- Usar `Spacer` para alinear contenido a los extremos

## 📋 Requisitos

- Ejercicio 01 completado

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

---

## Paso 1: Container como base de la tarjeta

```dart
Container(
  padding: const EdgeInsets.all(16),
  margin: const EdgeInsets.all(12),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
  ),
  child: child,
)
```

**Abre `starter/lib/main.dart`** y busca el `PASO 1`: borra la línea que dice `Quita esta línea` y
descomenta las siguientes.

✅ **Verifica**: debe verse una tarjeta blanca con sombra y bordes redondeados.

---

## Paso 2: Row + Column + Expanded

```dart
Row(
  children: [
    Icon(Icons.inventory_2, size: 40),
    SizedBox(width: 12),
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Nombre del elemento', style: TextStyle(fontWeight: FontWeight.bold)),
          Text('Descripción larga...', overflow: TextOverflow.ellipsis),
          PriceRow(), // vacío hasta el paso 3
        ],
      ),
    ),
  ],
)
```

**Resuelve el `PASO 2`** en `CardContent`: borra la línea marcada y descomenta el `Row`.

✅ **Verifica**: el texto largo NO debe desbordar la pantalla — debe cortarse con `...` si no cabe.

---

## Paso 3: Spacer para alinear un precio a la derecha

```dart
Row(
  children: [
    Text('Precio'),
    Spacer(),
    Text(r'$45.000', style: TextStyle(fontWeight: FontWeight.bold)),
  ],
)
```

**Resuelve el `PASO 3`** en `PriceRow`. La `r` antes de la comilla evita que `$` se lea como una variable.

✅ **Verifica**: el precio debe quedar pegado al borde derecho de la tarjeta, sin importar el
ancho del texto.

---

## ✅ Resultado final

Una tarjeta con ícono, nombre, descripción (truncada si es larga) y un precio alineado a la
derecha — el layout base que reutilizarás en el proyecto de esta semana.
