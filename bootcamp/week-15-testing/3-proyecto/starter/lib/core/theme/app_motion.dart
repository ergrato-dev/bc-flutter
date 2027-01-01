import 'package:flutter/animation.dart';

// ============================================
// THEME: AppMotion
// Duraciones y curvas de toda la app en un solo lugar — ver teoría 03.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo. Usa estas constantes en vez de escribir
// duraciones sueltas en cada widget.
abstract final class AppMotion {
  static const Duration medium = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 400);

  static const Curve standard = Curves.easeInOut;
  static const Curve enter = Curves.easeOut;
}
