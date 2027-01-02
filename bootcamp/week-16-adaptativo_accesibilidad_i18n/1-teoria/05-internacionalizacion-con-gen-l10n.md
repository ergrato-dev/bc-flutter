# Internacionalización con gen-l10n

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo sacar los textos del código a archivos `.arb`
- Cómo escribir plurales, fechas y precios que cambian con el idioma
- Qué idioma se muestra cuando el del teléfono no está traducido

## 📋 Conceptos Clave

### 1. Dos palabras

- **Internacionalización (i18n)**: preparar el código para varios idiomas. Se hace una vez.
- **Localización (l10n)**: traducir y adaptar a uno. Se hace por idioma.

Sirve aunque solo publiques en español: los textos quedan en un archivo que puede revisar alguien que no programa.

### 2. Configuración

```yaml
# pubspec.yaml
dependencies:
  flutter_localizations:
    sdk: flutter
  intl: 0.20.3

flutter:
  generate: true
```

```yaml
# l10n.yaml
arb-dir: lib/l10n
template-arb-file: app_es.arb
output-localization-file: app_localizations.dart
preferred-supported-locales: [es]
nullable-getter: false
```

`flutter_localizations` fija la versión de `intl` que acepta: usa la de `docs/stack-versions.md`.

### 3. Los archivos `.arb`

Son JSON: una clave por texto y, con `@clave`, su descripción y sus datos.

```json
{
  "@@locale": "es",
  "cartTitle": "Tu pedido",
  "itemCount": "{count, plural, =0{Tu pedido está vacío} =1{1 producto} other{{count} productos}}",
  "@itemCount": {
    "description": "Cantidad de productos en el pedido",
    "placeholders": { "count": { "type": "int" } }
  }
}
```

`app_en.arb` lleva las mismas claves, sin repetir las descripciones. `flutter pub get` o `flutter gen-l10n` generan la clase
`AppLocalizations`. No la edites: se sobrescribe.

### 4. Conectar y usar

```dart
import 'l10n/app_localizations.dart';

MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
  home: const OrderScreen(),
);

// En cualquier build():
final l10n = AppLocalizations.of(context);
Text(l10n.itemCount(3)); // 3 productos · 3 items
```

`localizationsDelegates` incluye también los textos propios de Flutter: «Cancelar» en un selector de fecha o «Atrás» en la
flecha de volver. El título usa `onGenerateTitle` porque en ese punto todavía no hay traducciones en el `context`.

### 5. Plurales, fechas y precios

Nunca armes frases pegando pedazos: `'$count ' + 'productos'` falla con 1, y otros idiomas tienen más de dos formas
plurales. La frase completa va en el `.arb`.

```json
"deliveryDate": "Entrega: {date}",
"@deliveryDate": {
  "placeholders": { "date": { "type": "DateTime", "format": "yMMMMd" } }
}
```

| Código | Español | Inglés |
|---|---|---|
| `l10n.deliveryDate(date)` | Entrega: 15 de marzo de 2027 | Delivery: March 15, 2027 |
| `l10n.total(12500)` | Total: 12.500 COP | Total: COP12,500 |

La moneda **no** cambia con el idioma: 12.500 pesos siguen siendo pesos. Solo cambia la forma de escribirlos.

### 6. Qué idioma se elige

Flutter compara los idiomas del teléfono, en orden, con `supportedLocales`. Si ninguno coincide usa el **primero de la
lista**, y por eso `l10n.yaml` pone `es` adelante. En iOS hay que declarar además los idiomas en `CFBundleLocalizations`
dentro de `ios/Runner/Info.plist`.

### 7. Errores que vienen de los datos

Un repositorio no tiene `context` ni debe conocer el idioma. Devuelve **qué** falló, y la pantalla elige el texto:

```dart
ItemsError() => ErrorRetryView(message: l10n.loadError, onRetry: retry),
```

## ⚠️ Errores Comunes

- **Traducir solo lo visible**: también van las etiquetas de accesibilidad, los mensajes de validación y los `SnackBar`.
- **Claves por su texto (`hola`, `hello`)**: nómbralas por su función (`homeTitle`).
- **Anchos justos**: el alemán ocupa cerca de un tercio más que el inglés. Deja espacio.

## 📚 Recursos Adicionales

- [Flutter docs — Internacionalización](https://docs.flutter.dev/ui/internationalization)
- [ICU — Formato de mensajes](https://unicode-org.github.io/icu/userguide/format_parse/messages/)

## ✅ Checklist de Verificación

- [ ] No queda ningún texto visible escrito en el código
- [ ] Los plurales están en el `.arb` y no en un `if`
- [ ] Sé qué ve alguien con el teléfono en un idioma que no traduje
