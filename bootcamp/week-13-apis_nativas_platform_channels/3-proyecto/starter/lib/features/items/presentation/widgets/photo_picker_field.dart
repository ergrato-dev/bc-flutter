import 'dart:io';

import 'package:material_ui/material_ui.dart';

// ============================================
// WIDGET: PhotoPickerField
// Campo de foto de CreateItemScreen. No conoce la cámara ni los permisos: recibe
// dos funciones que devuelven la ruta elegida, o null si no hubo foto.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Completa el TODO: conectar los dos botones.
class PhotoPickerField extends StatefulWidget {
  const PhotoPickerField({
    super.key,
    required this.onTakePhoto,
    required this.onPickFromGallery,
    required this.onChanged,
  });

  final Future<String?> Function() onTakePhoto;
  final Future<String?> Function() onPickFromGallery;
  final ValueChanged<String> onChanged;

  @override
  State<PhotoPickerField> createState() => _PhotoPickerFieldState();
}

class _PhotoPickerFieldState extends State<PhotoPickerField> {
  // Borra la siguiente línea cuando completes el TODO.
  // ignore: prefer_final_fields
  String? _photoPath;

  // TODO 3: escribe un método que reciba una de las dos funciones del widget,
  // espere la ruta y, si no es null, la guarde en _photoPath y avise con
  // widget.onChanged. Conéctalo a los dos botones. Cancelar no es un error.

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 32,
          backgroundImage: _photoPath != null ? FileImage(File(_photoPath!)) : null,
          child: _photoPath == null ? const Icon(Icons.add_a_photo, size: 32) : null,
        ),
        const SizedBox(width: 16),
        IconButton(
          tooltip: 'Tomar foto',
          icon: const Icon(Icons.camera_alt),
          onPressed: () {},
        ),
        IconButton(
          tooltip: 'Elegir de la galería',
          icon: const Icon(Icons.photo_library),
          onPressed: () {},
        ),
      ],
    );
  }
}
