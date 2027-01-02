/// Ejercicio 02 — Accesibilidad
/// Qué: corregir una pantalla que se ve bien pero no se puede usar con lector de pantalla.
/// Para qué: quien usa TalkBack o VoiceOver, letra grande o tiene baja visión
/// debe poder completar las mismas tareas que los demás.
library;

import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: PlaceScreen());
  }
}

class PlaceScreen extends StatefulWidget {
  const PlaceScreen({super.key});

  @override
  State<PlaceScreen> createState() => _PlaceScreenState();
}

class _PlaceScreenState extends State<PlaceScreen> {
  bool _saved = false;

  void _toggleSaved() => setState(() => _saved = !_saved);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Café Central'),
        actions: [
          IconButton(
            // ============================================
            // PASO 1: darle nombre al botón
            // ============================================
            // Descomenta la siguiente línea:
            // tooltip: 'Compartir',
            icon: const Icon(Icons.share),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Rating(stars: 4),
            const SizedBox(height: 16),
            const Address(),
            const SizedBox(height: 16),
            SaveButton(saved: _saved, onPressed: _toggleSaved),
            SaveStatus(saved: _saved),
          ],
        ),
      ),
    );
  }
}

/// Cinco iconos que, juntos, significan un solo dato.
class Rating extends StatelessWidget {
  const Rating({super.key, required this.stars});

  final int stars;

  @override
  Widget build(BuildContext context) {
    final icons = Row(
      mainAxisSize: MainAxisSize.min,
      children: [for (var i = 0; i < 5; i++) Icon(i < stars ? Icons.star : Icons.star_border)],
    );

    // ============================================
    // PASO 2: un solo anuncio para las cinco estrellas
    // ============================================
    return icons; // Quita esta línea
    // Descomenta la siguiente línea:
    // return Semantics(label: 'Calificación: $stars de 5', excludeSemantics: true, child: icons);
  }
}

class Address extends StatelessWidget {
  const Address({super.key});

  @override
  Widget build(BuildContext context) {
    // ============================================
    // PASO 3: contraste suficiente
    // ============================================
    const color = Color(0xFFBDBDBD); // Quita esta línea
    // Descomenta la siguiente línea:
    // final color = Theme.of(context).colorScheme.onSurfaceVariant;
    return Text('Calle 10 # 5-51', style: TextStyle(color: color));
  }
}

class SaveButton extends StatelessWidget {
  const SaveButton({super.key, required this.saved, required this.onPressed});

  final bool saved;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final icon = Icon(saved ? Icons.bookmark : Icons.bookmark_border);

    // ============================================
    // PASO 4: área táctil de 48 x 48 y nombre según el estado
    // ============================================
    return GestureDetector(onTap: onPressed, child: icon); // Quita esta línea
    // Descomenta las siguientes líneas:
    // return IconButton(
    //   tooltip: saved ? 'Quitar de guardados' : 'Guardar',
    //   icon: icon,
    //   onPressed: onPressed,
    // );
  }
}

/// Texto que cambia solo: quien no mira la pantalla no se entera si no se anuncia.
class SaveStatus extends StatelessWidget {
  const SaveStatus({super.key, required this.saved});

  final bool saved;

  @override
  Widget build(BuildContext context) {
    final text = Text(saved ? 'Guardado en tu lista' : 'Sin guardar');

    // ============================================
    // PASO 5: anunciar el cambio
    // ============================================
    return text; // Quita esta línea
    // Descomenta la siguiente línea:
    // return Semantics(liveRegion: true, child: text);
  }
}
