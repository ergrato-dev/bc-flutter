# Cómo se Pinta un Cuadro

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cuánto tiempo hay para pintar un cuadro y qué hilos participan
- Por qué no se mide el rendimiento en modo debug
- Qué hace Impeller y qué no puede hacer por ti

## 📋 Conceptos Clave

### 1. El presupuesto

Una pantalla de 60 Hz pide un cuadro nuevo cada **16,6 ms**; una de 120 Hz, cada **8,3 ms**. Si el cuadro no está listo, se
repite el anterior y el usuario ve un salto. A ese salto se le llama *jank*.

![El camino de un cuadro](../0-assets/01-camino-de-un-cuadro.svg)

- **Hilo de la interfaz**: ejecuta tu Dart. `build()`, layout y paint producen una lista de instrucciones de dibujo.
- **Hilo de raster**: convierte esas instrucciones en píxeles con la GPU.

Trabajan en cadena, y cada uno debe cumplir el presupuesto por su lado. Saber **cuál** se pasa dice dónde buscar.

| Barra alta en DevTools | Causa habitual | Teoría |
|---|---|---|
| Interfaz | Reconstrucciones de más, cálculos largos, JSON grande | 03 y 05 |
| Raster | Imágenes enormes, sombras, recortes, repintado de más | 04 |

### 2. Modos de compilación

| Modo | Comando | Para qué | ¿Sirve para medir? |
|---|---|---|---|
| debug | `flutter run` | Desarrollar: hot reload y comprobaciones | No |
| profile | `flutter run --profile` | Medir: compilado como release, con DevTools | **Sí** |
| release | `flutter run --release` | Publicar | Sin herramientas |

En debug, Dart se compila mientras corre y cada widget se comprueba. Una lista que salta en debug puede ir perfecta en
release. Medir ahí lleva a arreglar problemas que no existen.

El modo profile **no funciona en el simulador de iOS**, y un emulador usa la GPU de tu computador. Mide en un teléfono
real y, si puedes, en uno de gama baja: es el que tiene buena parte de tus usuarios.

### 3. Impeller

Es el motor que pinta. Prepara los *shaders* (los programas de la GPU) al compilar la app. El motor anterior, Skia, los
preparaba la primera vez que hacían falta, y por eso la primera animación saltaba.

| Plataforma | Estado en Flutter 3.50 |
|---|---|
| iOS | Único motor disponible |
| Android con API 29 o más | Activo por defecto |
| Android anterior o sin Vulkan | Usa OpenGL automáticamente |

Impeller no reduce tus reconstrucciones ni achica tus imágenes. Eso sigue siendo tuyo.

### 4. El método

1. **Reproduce** la lentitud en modo profile, en un teléfono.
2. **Mide** y apunta el número.
3. **Encuentra** la causa en DevTools. No la adivines.
4. **Cambia una sola cosa.**
5. **Mide otra vez.** Si el número no mejoró, deshaz el cambio.

Optimizar sin medir agrega código más difícil de leer a cambio de nada.

### 5. Casos de Uso Móvil

El usuario no dice «hay jank». Dice «la app es mala» o la desinstala. Google Play mide el arranque y los bloqueos de tu
app en los teléfonos reales y te lo muestra en *Android vitals*. Los bloqueos (ANR) y los cierres inesperados afectan tu
visibilidad en la tienda.

## ⚠️ Errores Comunes

- **Medir en debug o en un emulador**: los números no representan nada.
- **Optimizar lo que se ve feo en el código**: lo lento suele estar en otra parte.
- **Cambiar tres cosas a la vez**: no sabrás cuál sirvió.

## 📚 Recursos Adicionales

- [Flutter docs — Rendimiento de la interfaz](https://docs.flutter.dev/perf/ui-performance)
- [Flutter docs — Modos de compilación](https://docs.flutter.dev/testing/build-modes)
- [Flutter docs — Impeller](https://docs.flutter.dev/perf/impeller)

## ✅ Checklist de Verificación

- [ ] Sé cuántos milisegundos tiene un cuadro en mi teléfono
- [ ] Puedo decir qué hilo se pasa a partir de un síntoma
- [ ] Nunca mido en debug
