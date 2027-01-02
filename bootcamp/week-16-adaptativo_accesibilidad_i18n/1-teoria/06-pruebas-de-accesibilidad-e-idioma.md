# Pruebas de Accesibilidad, Tamaño e Idioma

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo cambiar el tamaño, la letra y el idioma dentro de un widget test
- Qué comprueban las pautas de `flutter_test` y qué no
- Cómo escribir un test que falle cuando falta una traducción

## 📋 Conceptos Clave

### 1. Cambiar la ventana

```dart
tester.view.devicePixelRatio = 1;            // así el tamaño queda en dp
tester.view.physicalSize = const Size(900, 700);
addTearDown(tester.view.reset);              // sin esto afecta al test siguiente

await tester.pumpWidget(const MyApp());
expect(find.byType(NavigationRail), findsOneWidget);
```

Por defecto un widget test usa 800 x 600: una ventana media, no un teléfono.

### 2. Cambiar la letra y el idioma

```dart
tester.platformDispatcher.textScaleFactorTestValue = 2;
tester.platformDispatcher.localesTestValue = const [Locale('en')];
addTearDown(tester.platformDispatcher.clearAllTestValues);
```

Un desbordamiento («RenderFlex overflowed») hace fallar el test por sí solo. Basta con pintar la pantalla con la letra al
200 %.

### 3. Las pautas de `flutter_test`

```dart
testWidgets('la lista cumple las pautas', (tester) async {
  final handle = tester.ensureSemantics();
  await tester.pumpWidget(const MyApp());

  await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
  await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
  await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  await expectLater(tester, meetsGuideline(textContrastGuideline));
  handle.dispose();
});
```

| Pauta | Comprueba |
|---|---|
| `androidTapTargetGuideline` | Áreas táctiles de 48 x 48 |
| `iOSTapTargetGuideline` | Áreas táctiles de 44 x 44 |
| `labeledTapTargetGuideline` | Todo lo que se toca tiene etiqueta |
| `textContrastGuideline` | Contraste de los textos pintados |

### 4. Lo que una prueba automática no ve

Que haya etiqueta no significa que sirva: `tooltip: 'botón'` pasa la prueba. Tampoco sabe si el orden de lectura tiene
sentido ni si el contraste de un icono alcanza. Por eso hay dos pasos:

1. **Automático**, en cada cambio: las cuatro pautas.
2. **A mano**, antes de entregar: una tarea completa con lector de pantalla y otra con la letra al máximo.

### 5. Comprobar lo que se oye

```dart
expect(find.bySemanticsLabel('Calificación: 4 de 5'), findsOneWidget);

expect(
  tester.getSemantics(find.text('Guardado en tu lista')),
  isSemantics(isLiveRegion: true),
);
```

### 6. Traducciones completas

Si falta una clave en `app_en.arb`, la app no falla: muestra el texto en español. Es fácil no darse cuenta. Un test
compara las claves:

```dart
Set<String> keys(String path) => (jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>)
    .keys
    .where((key) => !key.startsWith('@'))
    .toSet();

test('los dos idiomas tienen las mismas claves', () {
  expect(keys('lib/l10n/app_en.arb'), keys('lib/l10n/app_es.arb'));
});
```

## ⚠️ Errores Comunes

- **Olvidar `addTearDown`**: el tamaño o el idioma se quedan puestos y falla otro test, no el culpable.
- **Buscar textos en español en todos los tests**: fija el idioma en cada uno. El valor por defecto es `en_US`.
- **Dar por accesible la app porque los tests pasan**: cubren una parte. La otra se prueba a mano.

## 📚 Recursos Adicionales

- [Flutter docs — Pruebas de accesibilidad](https://docs.flutter.dev/ui/accessibility/accessibility-testing)
- [meetsGuideline — API](https://api.flutter.dev/flutter/flutter_test/meetsGuideline.html)
- [Android — Probar la accesibilidad](https://developer.android.com/guide/topics/ui/accessibility/testing)

## ✅ Checklist de Verificación

- [ ] Sé cambiar tamaño, letra e idioma dentro de un test
- [ ] Puedo nombrar algo que las pautas automáticas no detectan
- [ ] Un test avisa si falta una traducción
