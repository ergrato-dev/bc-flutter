# Proyecto Semana 16 — App Adaptativa, Accesible y en Dos Idiomas

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Llevar la app de la semana 15 a pantallas grandes, a personas que usan lector de pantalla o letra grande, y a un segundo
idioma, sin cambiar su arquitectura.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## 🌐 API utilizada

Igual que en las semanas 6-15: `jsonplaceholder.typicode.com` para los datos y `dummyjson.com` para el login
(`emilys`/`emilyspass`). Los datos que llegan de la API no se traducen; los textos de tu app, sí.

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

> ⚠️ El starter trae completa la app de las semanas 10-15. Para ejecutarla, configura Firebase y el proyecto nativo como
> en la semana 14. Para los tests no hace falta. Copia a `test/` los tests que escribiste en la semana 15.

`flutter pub get` genera `lib/l10n/app_localizations.dart` a partir de los `.arb`. Si agregas una clave con la app abierta,
corre `flutter gen-l10n`.

## 🐳 Validar con Docker

```bash
docker compose run --rm flutter flutter analyze
docker compose run --rm flutter flutter test
```

## 🛠️ Qué debes completar

Busca los `TODO` en `lib/`. Sigue este orden:

1. **TODO 1** — `main.dart`: conecta `AppLocalizations` (teoría 05).
2. **TODO 2** — todas las pantallas: lleva cada texto a `lib/l10n/app_es.arb` y tradúcelo en `app_en.arb`. Incluye
   validaciones, `SnackBar` y tooltips. El contador de favoritos usa un plural.
3. **TODO 3** — `app/adaptive_shell.dart`: navegación lateral cuando la ventana no es compacta (teoría 02).
4. **TODO 4** — `home_screen.dart`: una cuadrícula que calcule sus columnas, con altura que crezca con la letra
   (teoría 01).
5. **TODO 5** — accesibilidad: nombres, región viva y pantallas que se desplazan con letra grande (teorías 03 y 04).

`test/widget_test.dart` comprueba cada punto y falla hasta que lo completes. `test/regression_test.dart` pasa desde el
principio y debe seguir pasando. No modifiques ninguno de los dos.

### Recorrido con lector de pantalla

Los tests no oyen. En un teléfono o emulador, activa TalkBack o VoiceOver y, sin mirar la pantalla, inicia sesión, busca
un elemento, márcalo como favorito y cierra sesión. Escribe en el README de tu entrega qué no se entendía y qué cambiaste.

## 💡 Ejemplos de Adaptación por Dominio

- **Farmacia**: «{count, plural, =1{1 medicamento} other{{count} medicamentos}}» en los favoritos
- **Gimnasio**: lista de rutinas a la izquierda y el detalle a la derecha en una tableta del mostrador
- **Restaurante**: carta en inglés para turistas, con precios siempre en pesos

## 🏁 Reto opcional

- Muestra el detalle junto a la lista en ventanas expandidas (teoría 02, sección 3).
- Quita las animaciones decorativas si el usuario las desactivó en el sistema (teoría 04, sección 5).

## 🛠️ Entregables

1. App funcional en emulador o simulador, en español e inglés
2. TODO 1 a 5 completos, `flutter analyze` y `flutter test` en verde
3. README con la descripción de tu implementación y el recorrido con lector de pantalla

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
