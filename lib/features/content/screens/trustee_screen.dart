import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../models/content_models.dart';
import '../widgets/paged_content_view.dart';

class TrusteeScreen extends StatelessWidget {
  const TrusteeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.tileTrustee)),
      body: PagedContentView<TrusteeMessage>(
        load: (repository, page) => repository.getTrusteeMessages(page),
        emptyMessage: l10n.noTrusteeMessage,
        emptyIcon: Icons.record_voice_over_outlined,
        builder: (context, messages, _) {
          final theme = Theme.of(context);
          return [
            for (final item in messages)
              Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppAvatar(
                            name: item.name,
                            imageUrl: item.photoUrl,
                            radius: 32,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: theme.textTheme.titleMedium,
                                ),
                                if (item.designation.isNotEmpty)
                                  Text(
                                    item.designation,
                                    style: theme.textTheme.bodySmall,
                                  ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.format_quote,
                            color: theme.colorScheme.primary,
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      if (item.title.isNotEmpty) ...[
                        Text(
                          item.title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                      Text(item.message, style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
              ),
          ];
        },
      ),
    );
  }
}
