# Semántica y Lectores de Pantalla

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Qué recibe un lector de pantalla y de dónde sale
- Cómo nombrar, agrupar y callar elementos con `Semantics`
- Cómo avisar de un cambio que el usuario no puede ver

## 📋 Conceptos Clave

### 1. El árbol semántico

TalkBack (Android) y VoiceOver (iOS) no ven píxeles. Flutter les entrega un segundo árbol, el **semántico**, con
etiquetas, roles y acciones.

![Del árbol de widgets a lo que se oye](../0-assets/02-arbol-semantico.svg)

Los widgets de Material ya aportan la suya: `Text` se lee, `ElevatedButton` se anuncia como botón. Tu trabajo está en lo
que Flutter no puede adivinar: iconos, imágenes y dibujos propios.

### 2. Nombrar

```dart
// El tooltip es también la etiqueta que se oye.
IconButton(
  tooltip: 'Cerrar sesión',
  icon: const Icon(Icons.logout),
  onPressed: logout,
)

// Un CustomPainter no dice nada por sí mismo.
Semantics(label: 'Cargando', child: const LoadingRing())

// Una imagen informativa se describe.
Image.network(url, semanticLabel: 'Fachada de la biblioteca')
```

La etiqueta dice **qué hace** o qué significa, no qué dibujo es: «Cerrar sesión», no «Flecha a la derecha». No agregues la
palabra «botón»: el lector ya la dice.

### 3. Agrupar y callar

| Widget | Para qué | Ejemplo |
|---|---|---|
| `MergeSemantics` | Unir varios nodos en uno | Icono, nombre y precio de una fila |
| `ExcludeSemantics` | Quitar lo decorativo | Un fondo ilustrado |
| `Semantics(excludeSemantics: true)` | Reemplazar lo de adentro por una etiqueta | Cinco estrellas: «4 de 5» |

```dart
Semantics(
  label: 'Calificación: 4 de 5',
  excludeSemantics: true,
  child: Row(children: stars),
)
```

### 4. Estado, no solo nombre

Un favorito marcado con un corazón rojo es invisible para quien no ve. Se puede decir con el nombre de la acción o con
una propiedad:

```dart
IconButton(
  tooltip: isFavorite ? 'Quitar de favoritos' : 'Agregar a favoritos',
  icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
  onPressed: toggle,
)
```

`Semantics` también acepta `selected`, `checked`, `enabled` y `header`. Usa una de las dos formas, no ambas: «Quitar de
favoritos, seleccionado» confunde.

### 5. Cambios que no se ven

Si aparece un error y el foco está en otra parte, el usuario no se entera. Una región viva se lee cuando cambia:

```dart
Semantics(liveRegion: true, child: Text(message))
```

`SnackBar` ya lo hace por su cuenta. Para un aviso sin texto en pantalla existe `SemanticsService.sendAnnouncement`, pero
úsalo solo si no hay un widget que pueda ser región viva: interrumpe al usuario.

### 6. Pruébalo sin mirar

Activa TalkBack o VoiceOver, apaga la pantalla y completa una tarea: entrar, buscar un elemento, marcarlo como favorito.
En el emulador puedes ver el árbol semántico con `MaterialApp(showSemanticsDebugger: true)`.

| Gesto | TalkBack y VoiceOver |
|---|---|
| Siguiente o anterior | Deslizar a la derecha o a la izquierda |
| Activar | Doble toque |

## ⚠️ Errores Comunes

- **`GestureDetector` como botón**: no se anuncia como botón ni garantiza el tamaño. Usa `IconButton` o `InkWell` con
  `Semantics(button: true)`.
- **Etiquetar todo**: un `Semantics` alrededor de un `Text` hace que se lea dos veces.
- **Etiquetas en un solo idioma**: también se traducen (teoría 05).

## 📚 Recursos Adicionales

- [Flutter docs — Tecnologías de asistencia](https://docs.flutter.dev/ui/accessibility/assistive-technologies)
- [Semantics — API](https://api.flutter.dev/flutter/widgets/Semantics-class.html)

## ✅ Checklist de Verificación

- [ ] Todos mis botones de icono tienen `tooltip`
- [ ] Sé cuándo agrupar, cuándo callar y cuándo reemplazar
- [ ] Completé una tarea de mi app con el lector de pantalla y sin mirar
