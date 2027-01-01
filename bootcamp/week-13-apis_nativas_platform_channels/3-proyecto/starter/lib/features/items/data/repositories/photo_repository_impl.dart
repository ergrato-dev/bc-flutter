import '../../domain/repositories/photo_repository.dart';

// ============================================
// REPOSITORY IMPL: PhotoRepositoryImpl
// Único archivo que conoce permission_handler e image_picker — teorías 01, 02
// y 06.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Completa los dos TODOs. Necesitas importar permission_handler e image_picker.
class PhotoRepositoryImpl implements PhotoRepository {
  @override
  Future<String?> takePhoto() async {
    // TODO 1: asegura el permiso de cámara antes de abrirla: consulta su estado,
    // pídelo si está denegado y, si la denegación es permanente, abre los
    // ajustes de la app. Sin permiso, devuelve null. Con permiso, toma la foto
    // y devuelve su ruta (teorías 01 y 02).
    return null;
  }

  @override
  Future<String?> pickFromGallery() async {
    // TODO 2: abre la galería y devuelve la ruta elegida. No pidas ningún
    // permiso: el selector del sistema no lo necesita (teoría 02).
    return null;
  }
}
