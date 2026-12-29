import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/injection_container.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_list_card.dart';
import '../../content/widgets/paged_content_view.dart';
import '../models/benefit.dart';
import '../repository/benefits_repository.dart';

class BenefitsScreen extends StatelessWidget {
  const BenefitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.moduleBenefits)),
      body: PagedContentView<Benefit>(
        page: (page) => sl<BenefitsRepository>().getBenefits(page),
        emptyMessage: l.noBenefits,
        emptyIcon: Icons.card_giftcard_outlined,
        builder: (context, benefits, _) => [
          for (final benefit in benefits)
            AppListCard(
              icon: Icons.card_giftcard_outlined,
              title: benefit.title,
              subtitle: benefit.summary.isEmpty ? null : benefit.summary,
              subtitleMaxLines: 2,
              onTap: () => context.push('/benefits/detail', extra: benefit),
            ),
        ],
      ),
    );
  }
}
