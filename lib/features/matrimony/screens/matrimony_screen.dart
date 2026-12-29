import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_green_app_bar.dart';
import '../../../shared/widgets/app_raised_card.dart';
import '../models/sample_matrimony.dart';

/// The Matrimony tab: search, the family's own biodata and where they stand.
class MatrimonyScreen extends StatelessWidget {
  const MatrimonyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppGreenAppBar(title: l.navMatrimony),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _Hero(),
          const SizedBox(height: 12),
          _Entry(
            leading: const _Badge(child: Icon(Icons.search)),
            title: l.searchBiodata,
            subtitle: l.searchBiodataHint,
            onTap: () => context.push('/matrimony/filter'),
          ),
          _Entry(
            leading: const _Badge(child: Icon(Icons.family_restroom)),
            title: l.myChildrenBiodata,
            subtitle: l.biodataAdded(sampleChildrenCount),
            onTap: () => context.push('/matrimony/mine'),
          ),
          _Entry(
            leading: const _Badge(child: Icon(Icons.star_outline)),
            title: l.screenMatrimonyShortlist,
            subtitle: l.biodataSaved(sampleShortlistCount),
            onTap: () => context.push('/matrimony/shortlist'),
          ),
          const SizedBox(height: 8),
          Text(
            l.myStatus,
            style: theme.textTheme.titleMedium?.copyWith(color: colors.primary),
          ),
          const SizedBox(height: 4),
          for (final biodata in sampleBiodataStatus(l))
            _Entry(
              leading: _Badge(child: Text(biodata.name.characters.first)),
              title: biodata.name,
              subtitle: l.ageAndCity(biodata.age, biodata.city),
              trailing: _StatusTag(approved: biodata.approved),
              onTap: () => context.push('/matrimony/status'),
            ),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.active.header, colors.primary],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -36,
              top: -36,
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: colors.secondary.withValues(alpha: 0.55),
                    width: 18,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l.matrimonyHeroTitle,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: colors.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    l.matrimonyHeroSubtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The gold circle at the start of a row.
class _Badge extends StatelessWidget {
  const _Badge({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: 22,
      backgroundColor: colors.secondary,
      foregroundColor: colors.onSecondary,
      child: child,
    );
  }
}

class _Entry extends StatelessWidget {
  const _Entry({
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.trailing,
  });

  final Widget leading;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: AppRaisedCard(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        leading: leading,
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: trailing ?? const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    ),
  );
}

class _StatusTag extends StatelessWidget {
  const _StatusTag({required this.approved});

  final bool approved;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final color = approved ? AppColors.success : AppColors.warning;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        approved ? l.biodataApproved : l.biodataPending,
        style: Theme.of(context).textTheme.labelSmall
            ?.copyWith(color: color, fontWeight: FontWeight.w700),
      ),
    );
  }
}
