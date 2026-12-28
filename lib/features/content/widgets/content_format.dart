import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_snack_bar.dart';

/// Opens a web page, file, phone number or email outside the app, and says so
/// when it cannot. Other kinds of link from the server are not opened.
Future<void> openLink(BuildContext context, String link) async {
  const allowed = {'http', 'https', 'tel', 'mailto'};
  final uri = Uri.tryParse(link);
  var opened = false;
  if (uri != null && allowed.contains(uri.scheme)) {
    try {
      opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on Exception {
      opened = false;
    }
  }
  if (!opened && context.mounted) {
    AppSnackBar.show(
      context,
      AppLocalizations.of(context).cannotOpen,
      type: AppSnackType.error,
    );
  }
}

/// Only digits and a leading plus, as dialling links want.
String dialNumber(String phone) => phone.replaceAll(RegExp(r'[^0-9+]'), '');
