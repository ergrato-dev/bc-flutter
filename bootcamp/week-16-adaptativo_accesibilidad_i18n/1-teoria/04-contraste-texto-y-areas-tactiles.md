# Contraste, Texto y Áreas Táctiles

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Qué contraste y qué tamaño táctil exigen las pautas
- Cómo soportar letra al 200 % sin que se corte nada
- Cómo respetar las preferencias de movimiento del usuario

## 📋 Conceptos Clave

### 1. Números que sí se pueden comprobar

| Qué | Mínimo | De dónde sale |
|---|---|---|
| Contraste de texto normal | 4,5 : 1 | WCAG 2.2, nivel AA |
| Contraste de texto grande | 3 : 1 | WCAG 2.2, nivel AA |
| Contraste de iconos y bordes que informan | 3 : 1 | WCAG 2.2, nivel AA |
| Área táctil en Android | 48 x 48 dp | Guía de Android |
| Área táctil en iOS | 44 x 44 pt | Guía de Apple |
| Texto ampliado sin perder contenido | 200 % | WCAG 2.2, nivel AA |

WCAG es el estándar del W3C para accesibilidad. Nació para la web, pero sus criterios se aplican también a apps.

### 2. Colores por su papel, no por su valor

```dart
// ❌ Gris claro sobre fondo claro: se ve bien en tu monitor, no al sol.
Text(address, style: const TextStyle(color: Color(0xFFBDBDBD)));

// ✅ El esquema garantiza el contraste, también en tema oscuro.
Text(address, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant));
```

`ColorScheme.fromSeed` crea parejas que contrastan: `primary` con `onPrimary`, `surface` con `onSurface`. El contraste se
pierde al mezclar parejas o al escribir colores a mano.

El color tampoco puede ser la **única** señal. Un campo con error lleva borde rojo **y** mensaje; un favorito cambia de
color **y** de icono.

### 3. Letra grande

El usuario elige el tamaño en los ajustes del sistema. `Text` lo aplica solo; lo que falla son las alturas fijas.

```dart
// ❌ Se corta con letra grande.
SizedBox(height: 56, child: Text(name));

// ✅ La altura crece con la letra.
ConstrainedBox(
  constraints: const BoxConstraints(minHeight: 56),
  child: Text(name),
);

// ✅ Cuando el widget exige un número (una cuadrícula), escálalo igual.
final height = 80 * MediaQuery.textScalerOf(context).scale(16) / 16;
```

Todo formulario va dentro de un `SingleChildScrollView`: con letra al 200 % o con el teclado abierto, una `Column` sola
se desborda.

La escala no es una multiplicación fija: Android amplía menos los textos que ya son grandes. Por eso se mide con el
tamaño de tu letra (16) y no con `scale(80)`, que creería que 80 es una letra enorme y casi no la ampliaría.

### 4. Áreas táctiles

`IconButton` ya ocupa 48 x 48 aunque el icono mida 24. Un `GestureDetector` alrededor de un icono mide 24 x 24: es difícil
de tocar para cualquiera que vaya en un bus.

### 5. Menos movimiento

Algunas personas se marean con las animaciones y las desactivan en el sistema. Las tuyas deben respetarlo:

```dart
final duration = MediaQuery.disableAnimationsOf(context) ? Duration.zero : AppMotion.medium;
```

Una animación que informa, como un indicador de carga, puede quedarse. Las decorativas se quitan.

## ⚠️ Errores Comunes

- **Fijar la escala en 1 para que no se dañe el diseño**: le quita la app a quien necesita letra grande.
- **Comprobar el contraste a ojo**: usa la prueba automática de la teoría 06.
- **`maxLines: 1` en todo**: con letra grande oculta casi todo el texto. Deja que ocupe otra línea donde importe.

## 📚 Recursos Adicionales

- [Flutter docs — Diseño accesible](https://docs.flutter.dev/ui/accessibility/ui-design-and-styling)
- [WCAG 2.2 — Referencia rápida](https://www.w3.org/WAI/WCAG22/quickref/)
- [Apple — Accesibilidad](https://developer.apple.com/design/human-interface-guidelines/accessibility)

## ✅ Checklist de Verificación

- [ ] Uso colores del `ColorScheme` y no valores escritos a mano
- [ ] Ninguna altura fija contiene texto
- [ ] Recorrí mi app con la letra al máximo
