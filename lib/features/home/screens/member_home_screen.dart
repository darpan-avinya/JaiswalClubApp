import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/app_router.dart';
import '../../../core/router/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
// import '../../../shared/widgets/app_list_card.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_event.dart';
import '../../auth/bloc/auth_state.dart';
import '../../auth/models/user_model.dart';
import '../../auth/widgets/pending_approval_notice.dart';
import '../../profile/widgets/profile_photo.dart';
import '../bloc/guest_home_cubit.dart';
import '../widgets/home_banners.dart';
import '../widgets/home_top.dart';
import '../widgets/quick_menu.dart';
import '../widgets/week_card.dart';

/// A member's landing screen: shortcuts, banners and this week.
class MemberHomeScreen extends StatelessWidget {
  const MemberHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final auth = context.watch<AuthBloc>().state;
    final user = auth is AuthAuthenticated ? auth.user : null;

    return Scaffold(
      backgroundColor: AppColors.active.header,
      appBar: HomeAppBar(
        leading: ProfilePhoto(
          path: user?.profile?.image,
          name: user?.name,
          radius: 20,
        ),
        greeting: l.homeGreeting,
        title: user?.name ?? l.appName,
        onTitleTap: () => context.push(RouteNames.myProfile),
        actionIcon: Icons.notifications_outlined,
        actionTooltip: l.moduleNotifications,
        onAction: () => context.push('/notifications'),
      ),
      body: HomeBody(
        child: RefreshIndicator(
          onRefresh: () {
            context.read<AuthBloc>().add(const AuthRefreshRequested());
            return context.read<GuestHomeCubit>().load();
          },
          child: ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              // if (user != null) ...[
              //   AppListCard(
              //     leading: ProfilePhoto(
              //       path: user.profile?.image,
              //       name: user.name,
              //       radius: 22,
              //     ),
              //     title: l.welcomeUser(user.name),
              //     subtitle: user.profile?.city,
              //     onTap: () => context.push(RouteNames.myProfile),
              //   ),
              //   const SizedBox(height: 8),
              // ],
              HomeShortcuts(
                items: _shortcuts(context, l, user),
                featureColors: AppColors.matrimony,
                featureInk: AppColors.onMatrimony,
                featureSubtitle: l.matrimonySubtitle,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const PendingApprovalNotice(),
                    const HomeBanners(),
                    const SizedBox(height: 8),
                    WeekCard(
                      onSeeAll: () => context.push('/my-events/week'),
                      onEvent: () => context.push('/events/detail'),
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

  List<QuickMenuItem> _shortcuts(
    BuildContext context,
    AppLocalizations l,
    UserModel? user,
  ) {
    // Tabs are switched to; other screens open on top of Home.
    final items = [
      (Icons.favorite_outline, l.navMatrimony, RouteNames.matrimony, true),
      (Icons.contacts_outlined, l.moduleDirectory, '/directory', false),
      (Icons.event_outlined, l.navEvents, RouteNames.memberEvents, true),
      (Icons.volunteer_activism_outlined, l.moduleDonation, '/donation', false),
      (Icons.campaign_outlined, l.navNotices, RouteNames.memberNotices, false),
      (Icons.card_giftcard_outlined, l.tileBenefits, '/benefits', false),
      (Icons.bar_chart_outlined, l.moduleReports, '/reports', false),
    ];
    return [
      for (final (icon, label, path, isTab) in items)
        if (AppRouter.accessFor(path).allows(user))
          (
            icon: icon,
            label: label,
            onTap: () => isTab ? context.go(path) : context.push(path),
          ),
    ];
  }
}
