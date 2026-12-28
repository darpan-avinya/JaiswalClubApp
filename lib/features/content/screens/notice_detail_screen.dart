import 'package:material_ui/material_ui.dart';

import '../../../core/error/result.dart';
import '../../../core/localization/format_date.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_image.dart';
import '../../../shared/widgets/app_list_card.dart';
import '../models/content_models.dart';
import '../widgets/content_format.dart';
import '../widgets/content_view.dart';

class NoticeDetailScreen extends StatelessWidget {
  const NoticeDetailScreen({super.key, this.notice});

  /// The tapped notice. Without one (the Home card) the latest is shown.
  final Notice? notice;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selected = notice;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.screenNoticesDetail)),
      body: ContentView<List<Notice>>(
        load: (repository) async {
          if (selected != null) return Success([selected]);
          return switch (await repository.getNotices(1)) {
            Success(:final data) => Success(data.items),
            ErrorResult(:final failure) => ErrorResult(failure),
          };
        },
        isEmpty: (notices) => notices.isEmpty,
        emptyMessage: l10n.noNotices,
        emptyIcon: Icons.campaign_outlined,
        builder: (context, notices) {
          final theme = Theme.of(context);
          final item = notices.first;
          final attachment = item.attachment;
          return [
            Text(item.title, style: theme.textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              formatDate(context, item.date),
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            Text(item.body, style: theme.textTheme.bodyLarge),
            const SizedBox(height: 16),
            if (item.imageUrl != null)
              AppImage(url: item.imageUrl, height: 180),
            if (attachment != null) ...[
              const SizedBox(height: 8),
              AppListCard(
                icon: Icons.attach_file,
                title: attachment.name.isEmpty
                    ? l10n.attachment
                    : attachment.name,
                subtitle: l10n.tapToOpen,
                trailing: const Icon(Icons.download_outlined),
                onTap: () => openLink(context, attachment.url ?? ''),
              ),
            ],
          ];
        },
      ),
    );
  }
}
