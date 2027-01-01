# Ejercicio 03 — ShellRoute y Navegación por Tabs

> Construirás una navegación con bottom navigation bar persistente usando `ShellRoute`,
> descomentando código paso a paso. Es el ejercicio más largo de la semana.

## 🎯 Objetivos

- Construir un `ShellRoute` con `Scaffold` + `NavigationBar` compartidos
- Anidar rutas hijas dentro del `ShellRoute`
- Navegar entre tabs con `context.go()` (no `push()`)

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

## Paso 1: ShellRoute con Scaffold + NavigationBar

```dart
ShellRoute(
  builder: (context, state, child) {
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: indexForLocation(state.uri.path),
        onDestinationSelected: (index) => context.go(index == 0 ? '/' : '/about'),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.list), label: 'Inicio'),
          NavigationDestination(icon: Icon(Icons.info), label: 'Acerca de'),
        ],
      ),
    );
  },
  routes: tabRoutes,
)
```

**Abre `starter/lib/main.dart`** y resuelve el `PASO 1`: borra la línea marcada con
`Quita esta línea` y descomenta el `ShellRoute`. La función `indexForLocation` ya viene escrita.

✅ **Verifica**: la pestaña "Inicio" ahora tiene barra inferior. Si tocas "Acerca de", go_router
muestra su página de error: esa ruta todavía no existe.

---

## Paso 2: La segunda ruta hija

```dart
GoRoute(path: '/about', builder: (context, state) => const AboutTab()),
```

**Descomenta la sección `PASO 2`**, dentro de `tabRoutes`.

✅ **Verifica**: ambas pestañas deben mostrar contenido distinto al tocarlas, y la barra
inferior **no debe parpadear/reconstruirse** al cambiar de tab.

---

## Paso 3: Resaltar la pestaña activa correctamente

```dart
int indexForLocation(String location) => location.startsWith('/about') ? 1 : 0;
```

Esta función ya viene en el Paso 1 — en este paso solo debes **verificarla**, no hay código
nuevo que descomentar.

✅ **Verifica**: al tocar "Acerca de", el ícono resaltado en la barra inferior debe ser el
segundo, no el primero.

---

## ✅ Resultado final

Una app con 2 tabs (Inicio / Acerca de) y una barra inferior persistente que nunca se
reconstruye al cambiar entre ellas.
