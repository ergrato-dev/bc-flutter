# Ejercicio 03 — Deep Link al Tocar la Notificación

> Navega a una pantalla específica leyendo el `data` payload del mensaje — cubriendo tanto
> background como terminated.

## 🎯 Objetivos

- Leer `message.data` para decidir a dónde navegar
- Conectar `onMessageOpenedApp` (background → foreground) con `go_router`
- Resolver `getInitialMessage()` (terminated → foreground) cuando el inicio ya está montado

## 📋 Requisitos

- Flutter SDK local configurado, emulador/simulador corriendo
- Teoría 05 de esta semana completada
- Tu propio proyecto de Firebase (repite `flutterfire configure` para este starter)

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutterfire configure
flutter run
```

---

## Paso 1: inicializar Firebase

Igual que en los ejercicios anteriores, incluido el registro por FID en el proyecto nativo: **abre
`starter/lib/main.dart`** y descomenta los dos bloques `PASO 1`.

## Paso 2: leer el `data` del mensaje

La ruta sale de `data`, nunca del texto visible:

```dart
String? routeFromMessage(RemoteMessage? message) {
  final itemId = message?.data['itemId'];
  return message?.data['type'] == 'item_detail' && itemId != null ? '/items/$itemId' : null;
}
```

**Resuelve los dos bloques `PASO 2`**: las funciones `routeFromMessage()` y `openMessage()`, y el botón (borra la línea
marcada con `Quita esta línea`).

✅ **Verifica**: "Simular notificación" abre `DetailScreen` con "Elemento #42", y la flecha vuelve al inicio.

---

## Paso 3: conectar los toques reales

```dart
FirebaseMessaging.onMessageOpenedApp.listen(openMessage);               // estaba en background
openMessage(await FirebaseMessaging.instance.getInitialMessage());      // estaba cerrada
```

**Descomenta el `PASO 3`**, dentro de `listenToTaps()`. `HomeScreen` la llama en `initState()`: ahí el router ya muestra
el inicio, así que se puede navegar y volver. El ejercicio trae un test que simula los dos casos: córrelo con
`flutter test`.

✅ **Verifica** con un mensaje real: crea un mensaje de prueba en Firebase Console y, en las opciones adicionales, agrega
los datos personalizados `type` = `item_detail` e `itemId` = `7`. Tócalo con la app en segundo plano y luego con la app
cerrada: las dos veces abre "Elemento #7". Para conseguir el FID, usa el código del ejercicio 01.

## ✅ Resultado final

La app abre la pantalla de detalle que indica el mensaje, tanto si estaba en background como si estaba cerrada.
