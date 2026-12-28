import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/app_router.dart';
import '../../../core/router/route_names.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_list_card.dart';
import '../../../shared/widgets/developed_by.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_state.dart';
import '../../auth/widgets/logout_button.dart';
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
    final entries = [
      (Icons.favorite_outline, l.navMatrimony, RouteNames.matrimony, true),
      (Icons.contacts_outlined, l.moduleDirectory, '/directory', false),
      (Icons.event_outlined, l.navEvents, RouteNames.memberEvents, true),
      (Icons.volunteer_activism_outlined, l.moduleDonation, '/donation', false),
      (Icons.flag_outlined, l.moduleCampaigns, '/campaigns', false),
      (Icons.campaign_outlined, l.navNotices, RouteNames.memberNotices, false),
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
      (Icons.record_voice_over_outlined, l.tileTrustee, '/trustee', false),
      (Icons.groups_outlined, l.tileOfficeBearers, '/office-bearers', false),
      (Icons.play_circle_outline, l.tileVideos, '/videos', false),
      (
        Icons.card_membership_outlined,
        l.moduleMembership,
        RouteNames.membershipStatus,
        false,
      ),
      (Icons.card_giftcard_outlined, l.moduleBenefits, '/benefits', false),
      (Icons.rate_review_outlined, l.moduleFeedback, '/feedback', false),
      (Icons.bar_chart_outlined, l.moduleReports, '/reports', false),
      (Icons.call_outlined, l.tileContact, '/contact', false),
      (Icons.settings_outlined, l.moduleSettings, '/settings', false),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l.navMenu), actions: const [LogoutButton()]),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (user != null)
            AppListCard(
              leading: ProfilePhoto(
                path: user.profile?.image,
                name: user.name,
                radius: 22,
              ),
              title: user.name,
              subtitle: l.viewProfile,
              onTap: () => context.push(RouteNames.myProfile),
            ),
          const SizedBox(height: 8),
          for (final (icon, label, path, isTab) in entries)
            if (AppRouter.accessFor(path).allows(user))
              AppListCard(
                icon: icon,
                title: label,
                onTap: () => isTab ? context.go(path) : context.push(path),
              ),
          const Divider(height: 32),
          const DevelopedBy(),
        ],
      ),
    );
  }
}
