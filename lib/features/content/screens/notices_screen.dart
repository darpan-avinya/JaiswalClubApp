import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/format_date.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_list_card.dart';
import '../models/content_models.dart';
import '../widgets/paged_content_view.dart';

class NoticesScreen extends StatelessWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navNotices)),
      body: PagedContentView<Notice>(
        load: (repository, page) => repository.getNotices(page),
        emptyMessage: l10n.noNotices,
        emptyIcon: Icons.campaign_outlined,
        builder: (context, notices, _) => [
          for (final notice in notices)
            AppListCard(
              icon: Icons.campaign_outlined,
              title: notice.title,
              subtitle: formatDate(context, notice.date),
              onTap: () => context.push('/notices/detail', extra: notice),
            ),
        ],
      ),
    );
  }
}
