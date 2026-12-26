import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_bottom_sheet.dart';

/// Asks whether to take a new photo or choose one. `null` when dismissed.
Future<ImageSource?> showPhotoSourceSheet(BuildContext context) {
  final l = AppLocalizations.of(context);
  return showAppBottomSheet<ImageSource>(
    context,
    title: l.addPhoto,
    builder: (context) => Column(
      children: [
        for (final (source, icon, label) in [
          (ImageSource.camera, Icons.photo_camera_outlined, l.takePhoto),
          (
            ImageSource.gallery,
            Icons.photo_library_outlined,
            l.chooseFromGallery,
          ),
        ])
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(icon),
            title: Text(label),
            onTap: () => Navigator.pop(context, source),
          ),
      ],
    ),
  );
}
