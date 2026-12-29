import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/format_date.dart';
import '../../../core/router/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../bloc/guest_home_cubit.dart';
import '../models/guest_home_model.dart';
import '../widgets/home_banners.dart';
import '../widgets/home_top.dart';
import '../widgets/quick_menu.dart';
import '../widgets/week_card.dart';

/// Public landing screen: shortcuts, banners, this week and the latest notice.
class GuestHomeScreen extends StatelessWidget {
  const GuestHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: AppColors.active.header,
      appBar: HomeAppBar(
        leading: CircleAvatar(
          radius: 23,
          backgroundColor: colors.surface,
          child: Image.asset('assets/images/logo.png', height: 40),
        ),
        greeting: l10n.homeGreeting,
        title: l10n.welcomeGuest,
        actionIcon: Icons.translate,
        actionTooltip: l10n.language,
        onAction: () => context.push(RouteNames.language),
      ),
      body: HomeBody(
        child: RefreshIndicator(
          onRefresh: () => context.read<GuestHomeCubit>().load(),
          child: ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              HomeShortcuts(
                items: _shortcuts(context, l10n),
                // No matrimony without login, so events lead.
                featureColors: AppColors.events,
                featureInk: AppColors.onEvents,
                featureSubtitle: l10n.eventsSubtitle,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: colors.secondary,
                        foregroundColor: colors.onSecondary,
                      ),
                      onPressed: () => context.push(RouteNames.login),
                      child: Text(l10n.becomeMember),
                    ),
                    const SizedBox(height: 16),
                    // Only the server content waits; shortcuts always work.
                    const HomeBanners(),
                    const SizedBox(height: 8),
                    WeekCard(
                      onSeeAll: () => context.go(RouteNames.guestEvents),
                      onEvent: () => context.push('/events/detail'),
                    ),
                    BlocBuilder<GuestHomeCubit, GuestHomeState>(
                      builder: (context, state) => switch (state) {
                        GuestHomeLoaded(
                          data: GuestHomeModel(latestNotice: final notice?),
                        ) =>
                          _LatestNotice(notice: notice),
                        _ => const SizedBox.shrink(),
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<QuickMenuItem> _shortcuts(BuildContext context, AppLocalizations l10n) {
    // Tabs are switched to; other screens open on top of Home.
    QuickMenuItem tab(IconData icon, String label, String path) =>
        (icon: icon, label: label, onTap: () => context.go(path));
    QuickMenuItem page(IconData icon, String label, String path) =>
        (icon: icon, label: label, onTap: () => context.push(path));

    return [
      tab(Icons.event_outlined, l10n.navEvents, RouteNames.guestEvents),
      tab(Icons.campaign_outlined, l10n.navNotices, RouteNames.guestNotices),
      page(Icons.groups_outlined, l10n.tileOfficeBearers, '/office-bearers'),
      page(Icons.record_voice_over_outlined, l10n.tileTrustee, '/trustee'),
      tab(
        Icons.photo_library_outlined,
        l10n.navGallery,
        RouteNames.guestGallery,
      ),
      page(Icons.play_circle_outline, l10n.tileVideos, '/videos'),
      page(Icons.call_outlined, l10n.tileContact, '/contact'),
    ];
  }
}

class _LatestNotice extends StatelessWidget {
  const _LatestNotice({required this.notice});

  final HomeNotice notice;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final date = notice.date;
    final details = [
      if (date != null) formatDate(context, date),
      if (notice.audience.isNotEmpty) notice.audience,
    ].join(' · ');

    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.latestNotice,
                style: theme.textTheme.titleMedium,
              ),
            ),
            TextButton(
              onPressed: () => context.go(RouteNames.guestNotices),
              child: Text(l10n.viewAll),
            ),
          ],
        ),
        Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => context.push('/notices/detail'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // A tinted head sets the notice apart from the menu above.
                ColoredBox(
                  color: colors.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.campaign_outlined,
                          color: colors.onPrimaryContainer,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            details,
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: colors.onPrimaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        notice.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (notice.body.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          notice.body,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            l10n.readMore,
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: colors.primary,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward,
                            size: 18,
                            color: colors.primary,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
