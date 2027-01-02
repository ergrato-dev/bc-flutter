# Navegación Adaptativa y Estado

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo alternar entre `NavigationBar` y `NavigationRail` con `go_router`
- Cómo mostrar lista y detalle a la vez sin duplicar pantallas
- Qué estado se pierde al girar el teléfono o cambiar el tamaño de la ventana

## 📋 Conceptos Clave

### 1. Dos navegaciones, los mismos destinos

En una ventana ancha, la barra inferior queda lejos de los pulgares y desperdicia altura. La navegación lateral usa el
espacio que sobra. Los destinos son los mismos, así que se definen una vez:

```dart
typedef Destination = ({IconData icon, String label});

NavigationBar(
  selectedIndex: index,
  onDestinationSelected: onSelected,
  destinations: [
    for (final d in destinations) NavigationDestination(icon: Icon(d.icon), label: d.label),
  ],
);

NavigationRail(
  selectedIndex: index,
  onDestinationSelected: onSelected,
  labelType: NavigationRailLabelType.all,
  destinations: [
    for (final d in destinations)
      NavigationRailDestination(icon: Icon(d.icon), label: Text(d.label)),
  ],
);
```

### 2. Dónde va con `go_router`

El `ShellRoute` de la semana 3 es el lugar: recibe `child` (la pantalla actual) y decide qué lo rodea. Las rutas no
cambian.

```dart
ShellRoute(
  builder: (context, state, child) => AdaptiveShell(
    location: state.uri.toString(),
    child: child,
  ),
  routes: [/* las mismas */],
)
```

```dart
final wide = MediaQuery.sizeOf(context).width >= 600;
if (wide) {
  return Scaffold(
    body: Row(
      children: [
        SafeArea(child: rail),
        const VerticalDivider(width: 1),
        Expanded(child: child),
      ],
    ),
  );
}
return Scaffold(body: child, bottomNavigationBar: bar);
```

`Expanded` es obligatorio: sin él, `child` recibe un ancho infinito dentro del `Row` y falla.

### 3. Lista y detalle

En una ventana expandida, tocar un elemento cambia el panel derecho en vez de abrir otra pantalla. El widget del detalle
debe servir en los dos casos, así que va **sin** `Scaffold`: lo pone quien lo usa.

```dart
if (constraints.maxWidth >= 720) {
  return Row(
    children: [
      SizedBox(width: 320, child: ItemList(onTap: select)),
      Expanded(child: ItemDetail(item: selected)),
    ],
  );
}
return ItemList(onTap: openDetail);
```

### 4. Qué pasa con el estado al cambiar de tamaño

Girar el teléfono en Flutter **no** recrea la app: llega un tamaño nuevo y se llama a `build()`. Pero hay una trampa. Si
al cambiar de disposición un widget pasa a otro lugar del árbol, su `State` se destruye y se crea otro: se pierde el
texto del buscador o la posición de la lista.

| Dónde vive el dato | ¿Sobrevive al cambio de disposición? |
|---|---|
| `State` de un widget que cambia de lugar | No |
| `State` de un widget por encima del cambio | Sí |
| Un `Cubit` por encima del cambio | Sí |
| Posición de una lista con `PageStorageKey` | Sí, si su ruta no se destruye |

Regla práctica: el elemento seleccionado y el texto de búsqueda viven **por encima** del `if` que decide la disposición.

### 5. Casos de Uso Móvil

Gmail muestra la bandeja y el correo a la vez en una tableta. Al plegar el aparato queda solo el correo que estabas
leyendo: la selección se conservó porque no vivía en la lista.

## ⚠️ Errores Comunes

- **Rutas distintas para tableta**: duplican la navegación y rompen los deep links. Cambia la disposición, no la ruta.
- **Decidir con `OrientationBuilder`**: un teléfono horizontal y una tableta vertical no se parecen. El dato útil es el
  ancho.
- **Olvidar `SafeArea` en la navegación lateral**: en horizontal, la cámara puede tapar los iconos.

## 📚 Recursos Adicionales

- [Flutter docs — Buenas prácticas de diseño adaptativo](https://docs.flutter.dev/ui/adaptive-responsive/best-practices)
- [Flutter docs — SafeArea y MediaQuery](https://docs.flutter.dev/ui/adaptive-responsive/safearea-mediaquery)

## ✅ Checklist de Verificación

- [ ] Los destinos de la navegación están definidos una sola vez
- [ ] Mi detalle no incluye `Scaffold` y sirve en los dos casos
- [ ] Sé qué estado se pierde al girar y dónde ponerlo para conservarlo
