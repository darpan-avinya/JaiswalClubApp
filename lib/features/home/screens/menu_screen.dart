import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/router/app_router.dart';
import '../../../core/router/route_names.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_raised_card.dart';
import '../../../shared/widgets/developed_by.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_state.dart';
import '../../auth/widgets/logout_button.dart';
import '../widgets/home_top.dart';
import '../widgets/quick_menu.dart';
import '../../profile/widgets/profile_photo.dart';

/// Every module the signed-in user may open, with the profile on top.
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final auth = context.watch<AuthBloc>().state;
    final user = auth is AuthAuthenticated ? auth.user : null;

    // Tabs are switched to; other screens open on top of the menu.
    final groups = [
      (
        l.menuCommunity,
        [
          (Icons.favorite_outline, l.navMatrimony, RouteNames.matrimony, true),
          (Icons.contacts_outlined, l.moduleDirectory, '/directory', false),
          (Icons.event_outlined, l.navEvents, RouteNames.memberEvents, true),
          (
            Icons.groups_outlined,
            l.tileOfficeBearers,
            '/office-bearers',
            false,
          ),
        ],
      ),
      (
        l.menuUpdates,
        [
          (
            Icons.campaign_outlined,
            l.navNotices,
            RouteNames.memberNotices,
            false,
          ),
          (
            Icons.notifications_outlined,
            l.moduleNotifications,
            '/notifications',
            false,
          ),
          (
            Icons.photo_library_outlined,
            l.navGallery,
            RouteNames.memberGallery,
            false,
          ),
          (Icons.play_circle_outline, l.tileVideos, '/videos', false),
          (Icons.record_voice_over_outlined, l.tileTrustee, '/trustee', false),
        ],
      ),
      (
        l.menuSupport,
        [
          (
            Icons.volunteer_activism_outlined,
            l.moduleDonation,
            '/donation',
            false,
          ),
          (Icons.flag_outlined, l.moduleCampaigns, '/campaigns', false),
        ],
      ),
      (
        l.menuAccount,
        [
          (
            Icons.card_membership_outlined,
            l.moduleMembership,
            RouteNames.membershipStatus,
            false,
          ),
          (Icons.card_giftcard_outlined, l.moduleBenefits, '/benefits', false),
          (Icons.bar_chart_outlined, l.moduleReports, '/reports', false),
          (Icons.call_outlined, l.tileContact, '/contact', false),
          (Icons.settings_outlined, l.moduleSettings, '/settings', false),
        ],
      ),
    ];
    // What this user may not open is left out, and so is an empty group.
    final shown = [
      for (final (title, entries) in groups)
        (
          title,
          [
            for (final (icon, label, path, isTab) in entries)
              if (AppRouter.accessFor(path).allows(user))
                (
                  icon: icon,
                  label: label,
                  onTap: () => isTab ? context.go(path) : context.push(path),
                ),
          ],
        ),
    ].where((group) => group.$2.isNotEmpty).toList();

    return Scaffold(
      backgroundColor: AppColors.active.header,
      appBar: HomeAppBar(
        leading: ProfilePhoto(
          path: user?.profile?.image,
          name: user?.name,
          radius: 20,
        ),
        title: user?.name ?? l.navMenu,
        subtitle: l.viewProfile,
        onTitleTap: () => context.push(RouteNames.myProfile),
        actionIcon: Icons.logout,
        actionTooltip: l.logout,
        onAction: () => confirmLogout(context),
      ),
      // Everything is built at once: the menu is short.
      body: HomeBody(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            children: [
              for (final (index, (title, items)) in shown.indexed)
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    if (index == 0) const HomeTopEnd(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                      child: _Group(title: title, items: items),
                    ),
                  ],
                ),
              const SizedBox(height: 8),
              const DevelopedBy(),
            ],
          ),
        ),
      ),
    );
  }
}

/// One card of the menu: a heading over its icons.
class _Group extends StatelessWidget {
  const _Group({required this.title, required this.items});

  final String title;
  final List<QuickMenuItem> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppRaisedCard(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 14, 8, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                title,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 8),
            QuickMenu(columns: 3, items: items),
          ],
        ),
      ),
    );
  }
}
