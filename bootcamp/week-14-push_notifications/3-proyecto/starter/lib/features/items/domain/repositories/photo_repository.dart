// ============================================
// CONTRATO: PhotoRepository
// Lo que la app necesita de la cámara y la galería, sin nombrar ningún plugin.
// Las pruebas lo cambian por uno falso: en un test no hay cámara (teoría 06).
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo — no necesitas modificarlo.
abstract class PhotoRepository {
  /// Toma una foto y devuelve su ruta local, o `null` si no hay permiso o el
  /// usuario canceló.
  Future<String?> takePhoto();

  /// Elige una foto de la galería y devuelve su ruta local, o `null` si el
  /// usuario canceló.
  Future<String?> pickFromGallery();
}
