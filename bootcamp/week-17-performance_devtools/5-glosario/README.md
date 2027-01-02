# Glosario — Semana 17: Performance y DevTools

Términos técnicos clave introducidos esta semana, ordenados alfabéticamente.

---

**Android vitals**
Métricas de tu app en teléfonos reales que recoge Google Play: cierres, bloqueos, arranque y cuadros lentos.

**ANR (Application Not Responding)**
Aviso de Android cuando la app no responde durante varios segundos.

**Cuadro (frame)**
Cada imagen que se pinta en la pantalla. A 60 Hz hay 16,6 ms para cada una.

**DevTools**
Herramientas de Flutter y Dart para medir cuadros, CPU, memoria, red y tamaño.

**Fuga de memoria**
Objeto que ya no se usa pero sigue vivo porque algo conserva una referencia a él.

**Impeller**
Motor de pintado de Flutter. Prepara los shaders al compilar la app.

**Isolate**
Hilo de Dart con su propia memoria. Se comunica con copias de datos, no con variables compartidas.

**Jank**
Salto visible: un cuadro que no estuvo listo a tiempo.

**Modo profile**
Compilación con el rendimiento de release y las herramientas de medición activas.

**Raster**
Etapa que convierte las instrucciones de dibujo en píxeles, en su propio hilo.

**RepaintBoundary**
Widget que da una capa propia a su hijo para que se repinte por separado.

**ResizeImage**
Proveedor que decodifica una imagen a un tamaño menor que el original.

**select**
Escucha un solo valor derivado del estado: el widget se reconstruye si ese valor cambia.

**Timeline**
Registro de lo que hizo cada hilo, en orden. `Timeline.timeSync` le agrega tus propios nombres.
