import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';

// ============================================
// WIDGET: PhotoPickerField
// Campo de foto de CreateItemScreen — semana 13.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo — no necesitas modificarlo.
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
  String? _photoPath;

  Future<void> _select(Future<String?> Function() source) async {
    final path = await source();
    if (path == null || !mounted) return; // cancelar no es un error
    setState(() => _photoPath = path);
    widget.onChanged(path);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Row(
      children: [
        CircleAvatar(
          radius: 32,
          backgroundImage: _photoPath != null ? FileImage(File(_photoPath!)) : null,
          child: _photoPath == null ? const Icon(Icons.add_a_photo, size: 32) : null,
        ),
        const SizedBox(width: 16),
        IconButton(
          tooltip: l10n.takePhoto,
          icon: const Icon(Icons.camera_alt),
          onPressed: () => _select(widget.onTakePhoto),
        ),
        IconButton(
          tooltip: l10n.pickPhoto,
          icon: const Icon(Icons.photo_library),
          onPressed: () => _select(widget.onPickFromGallery),
        ),
      ],
    );
  }
}
