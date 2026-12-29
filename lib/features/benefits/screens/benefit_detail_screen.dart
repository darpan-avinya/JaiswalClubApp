import 'package:material_ui/material_ui.dart';

import '../../../core/localization/format_date.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_empty_view.dart';
import '../../../shared/widgets/app_image.dart';
import '../../content/widgets/content_format.dart';
import '../models/benefit.dart';

/// The tapped offer. The list already has all of it, so nothing is loaded.
class BenefitDetailScreen extends StatelessWidget {
  const BenefitDetailScreen({super.key, this.benefit});

  final Benefit? benefit;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final item = benefit;
    return Scaffold(
      appBar: AppBar(title: Text(l.screenBenefitsDetail)),
      body: item == null
          ? AppEmptyView(
              message: l.noBenefits,
              icon: Icons.card_giftcard_outlined,
            )
          : _content(context, l, item),
    );
  }

  Widget _content(BuildContext context, AppLocalizations l, Benefit item) {
    final theme = Theme.of(context);
    final rows = [
      (l.discount, item.discount),
      (l.validTill, formatDate(context, item.validTill)),
      (
        l.areaLabel,
        item.allIndia
            ? l.allIndia
            : [item.city, item.state].where((s) => s.isNotEmpty).join(', '),
      ),
    ].where((row) => row.$2.isNotEmpty).toList();

    return SafeArea(
      top: false,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (item.imageUrl != null) ...[
            AppImage(
              url: item.imageUrl,
              icon: Icons.card_giftcard_outlined,
              height: 180,
            ),
            const SizedBox(height: 16),
          ],
          Text(item.title, style: theme.textTheme.titleLarge),
          if (rows.isNotEmpty) ...[
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    for (final (label, value) in rows)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                label,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                            Expanded(child: Text(value)),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
          if (item.description.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(item.description, style: theme.textTheme.bodyLarge),
          ],
          if (item.phone.isNotEmpty) ...[
            const SizedBox(height: 16),
            AppButton(
              label: l.call,
              icon: Icons.call_outlined,
              onPressed: () =>
                  openLink(context, 'tel:${dialNumber(item.phone)}'),
            ),
          ],
        ],
      ),
    );
  }
}
