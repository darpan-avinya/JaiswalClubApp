import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../l10n/app_localizations.dart';

/// Credit shown on splash, contact, menu and settings.
class DevelopedBy extends StatelessWidget {
  const DevelopedBy({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(AppLocalizations.of(context).developedBy, style: muted),
        Text(
          AppLocalizations.of(context).developerName,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
        Text(AppConstants.developerPhone, style: muted),
        Text(AppConstants.developerWebsite, style: muted),
      ],
    );
  }
}
