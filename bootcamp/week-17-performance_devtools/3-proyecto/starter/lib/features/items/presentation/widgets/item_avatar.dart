import 'dart:io';

import 'package:material_ui/material_ui.dart';

// ============================================
// WIDGET: ItemAvatar
// La foto del elemento o, si no tiene, un icono. Lo usan la tarjeta y el
// detalle, cada uno con su radio.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// TODO 2: una foto de la cámara mide unos 4000 x 3000 píxeles y aquí se ve en 40
// puntos. Decodifícala al tamaño en que se muestra (teoría 04).
class ItemAvatar extends StatelessWidget {
  const ItemAvatar({super.key, required this.photoPath, this.radius = 20});

  final String? photoPath;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final path = photoPath;
    return CircleAvatar(
      radius: radius,
      backgroundImage: path == null ? null : FileImage(File(path)),
      child: path == null ? Icon(Icons.inventory_2, size: radius) : null,
    );
  }
}
