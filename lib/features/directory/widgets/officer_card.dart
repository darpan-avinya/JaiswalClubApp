import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_raised_card.dart';
import '../../content/widgets/content_format.dart';
import '../models/directory_models.dart';

/// One office bearer in a list; opens the profile.
class OfficerCard extends StatelessWidget {
  const OfficerCard({
    super.key,
    required this.officer,
    this.showCity = false,
    this.canCall = false,
  });

  final DirectoryOfficer officer;
  final bool showCity;

  /// Ends with a call button, when the server gave the number.
  final bool canCall;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final phone = officer.phone;
    final post = [
      officer.role,
      if (showCity) officer.city,
    ].where((s) => s.isNotEmpty).join(' · ');

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: AppRaisedCard(
        child: InkWell(
          onTap: () => context.push('/directory/officer', extra: officer),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
            child: Row(
              children: [
                AppAvatar(
                  name: officer.name,
                  imageUrl: officer.photoUrl,
                  gold: true,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        officer.name,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (post.isNotEmpty)
                        Text(
                          post,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ),
                if (canCall && phone != null && phone.isNotEmpty)
                  IconButton(
                    tooltip: AppLocalizations.of(context).call,
                    color: colors.primary,
                    icon: const Icon(Icons.call_outlined),
                    onPressed: () =>
                        openLink(context, 'tel:${dialNumber(phone)}'),
                  )
                else
                  const Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(Icons.chevron_right),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
