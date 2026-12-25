import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// The only way to show a message popup with a single OK button. To ask for
/// confirmation use `showAppConfirmSheet`.
Future<void> showAppDialog(
  BuildContext context, {
  required String title,
  required String message,
}) {
  return showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: SingleChildScrollView(child: Text(message)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(AppLocalizations.of(context).ok),
        ),
      ],
    ),
  );
}
