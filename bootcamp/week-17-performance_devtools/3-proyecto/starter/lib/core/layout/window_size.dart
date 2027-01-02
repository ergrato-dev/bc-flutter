import 'package:flutter/widgets.dart';

// ============================================
// LAYOUT: WindowSize
// Clases de ancho de Material 3: se decide por el ancho de la ventana, nunca
// por el tipo de aparato. Ver teoría 01 de la semana 16.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo. Úsalo en vez de repartir números por la app.
enum WindowSize {
  compact,
  medium,
  expanded;

  static WindowSize of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 840) return WindowSize.expanded;
    if (width >= 600) return WindowSize.medium;
    return WindowSize.compact;
  }
}

/// Cuánto amplió la letra el usuario, medido sobre el tamaño del texto de las
/// tarjetas. Sirve para las alturas que un widget exige como número.
double textScaleOf(BuildContext context) => MediaQuery.textScalerOf(context).scale(16) / 16;
