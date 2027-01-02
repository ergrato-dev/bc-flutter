import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../domain/repositories/photo_repository.dart';

// ============================================
// REPOSITORY IMPL: PhotoRepositoryImpl
// Único archivo que conoce permission_handler e image_picker — semana 13.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo — no necesitas modificarlo.
class PhotoRepositoryImpl implements PhotoRepository {
  final _picker = ImagePicker();

  @override
  Future<String?> takePhoto() async {
    if (!await _ensureCameraPermission()) return null;
    return _pick(ImageSource.camera);
  }

  @override
  Future<String?> pickFromGallery() => _pick(ImageSource.gallery);

  Future<String?> _pick(ImageSource source) async {
    final photo = await _picker.pickImage(source: source);
    return photo?.path;
  }

  Future<bool> _ensureCameraPermission() async {
    var status = await Permission.camera.status;
    if (status.isDenied) status = await Permission.camera.request();
    if (status.isPermanentlyDenied) await openAppSettings();
    return status.isGranted;
  }
}
