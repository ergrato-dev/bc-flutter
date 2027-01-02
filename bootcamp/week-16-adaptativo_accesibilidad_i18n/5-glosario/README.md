# Glosario — Semana 16: Interfaz Adaptativa, Accesibilidad e i18n

Términos técnicos clave introducidos esta semana, ordenados alfabéticamente.

---

**ARB (Application Resource Bundle)**
Archivo JSON con los textos de un idioma: una clave por mensaje y, con `@clave`, su descripción y sus datos.

**Área táctil**
Superficie que responde al toque, que puede ser mayor que el icono. Mínimo 48 x 48 dp en Android y 44 x 44 pt en iOS.

**Clase de ancho (window size class)**
Categoría de la ventana según su ancho: compacta, media o expandida. Reemplaza la pregunta «¿es un teléfono o una tableta?».

**Contraste**
Relación de luminosidad entre el texto y su fondo. WCAG AA pide al menos 4,5 : 1 en texto normal.

**gen-l10n**
Herramienta de Flutter que genera la clase `AppLocalizations` a partir de los archivos `.arb`.

**i18n / l10n**
Abreviaturas de *internationalization* y *localization*: preparar el código para varios idiomas, y traducirlo a uno. El número cuenta las letras omitidas.

**LayoutBuilder**
Widget que entrega las restricciones de su padre: cuánto espacio tiene **ese** widget, no la ventana.

**Lista y detalle**
Disposición que muestra la lista y el elemento elegido a la vez cuando hay ancho suficiente.

**Locale**
Idioma y, opcionalmente, región: `es`, `es_CO`, `en_US`. Decide textos, fechas y separadores.

**NavigationRail**
Navegación vertical al costado, pensada para ventanas medias y expandidas.

**Región viva (live region)**
Zona cuyo texto lee el lector de pantalla cuando cambia, aunque el foco esté en otra parte.

**Semantics**
Widget que agrega o reemplaza la información que recibe un lector de pantalla.

**TalkBack / VoiceOver**
Lectores de pantalla de Android y de iOS.

**TextScaler**
Ampliación de letra que eligió el usuario. En Android no es lineal: los textos grandes crecen menos.
