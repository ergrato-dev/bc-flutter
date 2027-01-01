# Ejercicio 02 — Hero Entre Pantallas

> Conectarás una lista de tarjetas de color con su pantalla de detalle usando `Hero`, para que la
> tarjeta tocada "vuele" hasta su posición final en vez de aparecer de golpe, descomentando código
> paso a paso.

## 🎯 Objetivos

- Envolver el elemento visual central de una tarjeta en `Hero` con un `tag` único
- Emparejar ese `Hero` con otro de mismo `tag` en la pantalla de detalle
- Reconocer por qué el `tag` debe incluir el identificador del ítem, no un string fijo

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

## Paso 1: Hero en la tarjeta de la lista

```dart
Hero(
  tag: 'color-square-${color.index}',
  child: Container(width: 56, height: 56, color: color.value),
)
```

**Abre `starter/lib/main.dart`** y resuelve la sección `PASO 1`: borra la línea marcada con `Quita esta línea` y
descomenta el `Hero` dentro de `ListTile.leading`.

---

## Paso 2: Hero (mismo tag) en el detalle

```dart
Hero(
  tag: 'color-square-${color.index}',
  child: Container(width: 200, height: 200, color: color.value),
)
```

**Resuelve la sección `PASO 2`** en `DetailScreen` — el `tag` debe coincidir **exactamente**
con el de la lista (mismo `color.index`).

✅ **Verifica**: al tocar una tarjeta, el cuadro de color viaja desde su posición en la lista
hasta el centro de la pantalla de detalle, cambiando de tamaño en el camino. Si no vuela, revisa que ambos
`tag` sean idénticos. El ejercicio trae un test: córrelo con `flutter test`.

---

## Paso 3: tag único por instancia, no un string fijo

Cambia temporalmente ambos `tag` a un string fijo (`'color-square'`, sin `${color.index}`) y
vuelve a correr la app.

✅ **Verifica**: la lista se ve igual, pero al tocar una tarjeta la consola muestra
`There are multiple heroes that share the same tag within a subtree`. Flutter busca las parejas cuando empieza la
navegación, y en la lista hay tres `Hero` con el mismo `tag`: no puede saber cuál vuela. **Revierte el cambio** y
deja `${color.index}` en ambos; en el proyecto harás lo mismo con `item.id`.

---

## ✅ Resultado final

Una transición `Hero` funcional entre lista y detalle, con la razón concreta (varias
instancias en la misma pantalla) de por qué el `tag` siempre debe incluir un identificador único.
