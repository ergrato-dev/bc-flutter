# Informe de rendimiento

- **Dispositivo**: [modelo y versión del sistema; un teléfono real, no un emulador]
- **Modo**: profile (`flutter run --profile`)
- **Frecuencia de la pantalla**: [60, 90 o 120 Hz] → presupuesto por cuadro: [ms]

| TODO | Qué hice en la app | Qué medí en DevTools | Antes | Después |
|---|---|---|---|---|
| 1 | Marcar un favorito | Widgets reconstruidos | | |
| 2 | Abrir la lista con 5 elementos con foto | Memoria de las imágenes | | |
| 3 | Recargar la lista | Tiempo de raster por cuadro | | |
| 4 | Abrir el detalle | Cuadro más lento del hilo de la interfaz | | |

## Qué cambio valió la pena y cuál no

[Dos o tres frases, con los números de la tabla]

## Algo lento que encontré y que no estaba en la lista

[Qué era, cómo lo encontraste en DevTools y qué harías]
