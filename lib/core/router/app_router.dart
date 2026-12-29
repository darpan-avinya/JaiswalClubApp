import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/auth/bloc/auth_bloc.dart';
import '../../features/auth/bloc/delete_account_cubit.dart';
import '../../features/auth/repository/auth_repository.dart';
import '../../features/auth/screens/delete_account_screen.dart';
import '../../features/auth/bloc/auth_state.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/benefits/models/benefit.dart';
import '../../features/benefits/screens/benefit_detail_screen.dart';
import '../../features/benefits/screens/benefits_screen.dart';
import '../../features/content/models/content_models.dart';
import '../../features/content/screens/album_photos_screen.dart';
import '../../features/content/screens/contact_screen.dart';
import '../../features/content/screens/gallery_screen.dart';
import '../../features/content/screens/notice_detail_screen.dart';
import '../../features/content/screens/notices_screen.dart';
import '../../features/content/screens/office_bearers_screen.dart';
import '../../features/content/screens/trustee_screen.dart';
import '../../features/content/screens/videos_screen.dart';
import '../../features/directory/models/directory_models.dart';
import '../../features/directory/screens/directory_city_screen.dart';
import '../../features/directory/screens/directory_screen.dart';
import '../../features/directory/screens/directory_search_screen.dart';
import '../../features/directory/screens/officer_profile_screen.dart';
import '../../features/events/screens/events_screen.dart';
import '../../features/home/bloc/guest_home_cubit.dart';
import '../../features/home/screens/guest_home_screen.dart';
import '../../features/home/screens/member_home_screen.dart';
import '../../features/home/screens/menu_screen.dart';
import '../../features/language/screens/language_screen.dart';
import '../../features/matrimony/screens/matrimony_screen.dart';
import '../../features/membership/bloc/payment_cubit.dart';
import '../../features/membership/models/membership.dart';
import '../../features/membership/repository/membership_repository.dart';
import '../../features/membership/screens/membership_status_screen.dart';
import '../../features/membership/screens/payment_result_screen.dart';
import '../../features/membership/screens/payment_screen.dart';
import '../../features/membership/screens/plans_screen.dart';
import '../../features/placeholder/screens/placeholder_screen.dart';
import '../../features/profile/bloc/profile_form_cubit.dart';
import '../../features/profile/repository/profile_repository.dart';
import '../../features/profile/screens/profile_form_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/settings/bloc/phone_privacy_cubit.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../../features/shell/tab_shell.dart';
import '../../features/startup/bloc/startup_cubit.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/back_to_home_scope.dart';
import '../access/access.dart';
import '../di/injection_container.dart';
import '../localization/locale_cubit.dart';
import 'pending_screens.dart';
import 'route_names.dart';

/// Centralized GoRouter configuration driven by [AuthBloc] state.
abstract final class AppRouter {
  static GoRouter createRouter(
    AuthBloc authBloc,
    LocaleCubit localeCubit,
    StartupCubit startup,
  ) {
    return GoRouter(
      initialLocation: RouteNames.splash,
      refreshListenable: Listenable.merge([
        _GoRouterRefreshStream(authBloc.stream),
        _GoRouterRefreshStream(startup.stream),
      ]),
      redirect: (context, state) => redirectFor(
        authBloc.state,
        hasLanguage: localeCubit.state != null,
        location: state.matchedLocation,
        appReady: startup.state == StartupStatus.ready,
      ),
      routes: [
        GoRoute(
          path: RouteNames.splash,
          builder: (context, state) => BlocBuilder<StartupCubit, StartupStatus>(
            bloc: startup,
            builder: (context, status) => SplashScreen(
              updateRequired: status == StartupStatus.updateRequired,
            ),
          ),
        ),
        GoRoute(
          path: RouteNames.language,
          builder: (context, state) => const LanguageScreen(),
        ),
        GoRoute(
          path: RouteNames.login,
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: RouteNames.register,
          // Only reachable right after the OTP check of a new number.
          redirect: (context, state) =>
              state.extra is String ? null : RouteNames.login,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<ProfileFormCubit>(),
            child: ProfileFormScreen(newMobile: state.extra! as String),
          ),
        ),
        GoRoute(
          path: RouteNames.myProfile,
          builder: (context, state) => const ProfileScreen(),
        ),
        GoRoute(
          path: RouteNames.editProfile,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<ProfileFormCubit>(),
            child: const ProfileFormScreen(),
          ),
        ),
        GoRoute(
          path: '/directory',
          builder: (context, state) => const DirectoryScreen(),
        ),
        GoRoute(
          path: '/directory/city',
          builder: (context, state) => DirectoryCityScreen(
            city: state.extra as DirectoryCity?,
            art: int.tryParse(state.uri.queryParameters['art'] ?? '') ?? 0,
          ),
        ),
        GoRoute(
          path: '/directory/officer',
          builder: (context, state) =>
              OfficerProfileScreen(officer: state.extra as DirectoryOfficer?),
        ),
        GoRoute(
          path: '/directory/search',
          builder: (context, state) => const DirectorySearchScreen(),
        ),
        GoRoute(
          path: '/benefits',
          builder: (context, state) => const BenefitsScreen(),
        ),
        GoRoute(
          path: '/benefits/detail',
          builder: (context, state) =>
              BenefitDetailScreen(benefit: state.extra as Benefit?),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => BlocProvider(
            create: (_) => PhonePrivacyCubit(sl<ProfileRepository>()),
            child: const SettingsScreen(),
          ),
        ),
        GoRoute(
          path: '/settings/delete-account',
          builder: (context, state) => BlocProvider(
            create: (_) => DeleteAccountCubit(sl<AuthRepository>()),
            child: const DeleteAccountScreen(),
          ),
        ),
        GoRoute(
          path: RouteNames.membershipPlans,
          builder: (context, state) => const PlansScreen(),
        ),
        GoRoute(
          path: RouteNames.membershipPay,
          builder: (context, state) => BlocProvider(
            create: (_) => PaymentCubit(sl<MembershipRepository>()),
            child: const PaymentScreen(),
          ),
        ),
        GoRoute(
          path: RouteNames.membershipResult,
          // Only reachable right after sending a payment.
          redirect: (context, state) =>
              state.extra is Membership ? null : RouteNames.membershipStatus,
          builder: (context, state) =>
              PaymentResultScreen(membership: state.extra! as Membership),
        ),
        GoRoute(
          path: RouteNames.membershipStatus,
          builder: (context, state) => const MembershipStatusScreen(),
        ),
        _guestShell(),
        _memberShell(),
        // Public information. Details get the tapped item as `extra`.
        GoRoute(
          path: RouteNames.memberNotices,
          builder: (context, state) => const NoticesScreen(),
        ),
        GoRoute(
          path: RouteNames.memberGallery,
          builder: (context, state) => const GalleryScreen(),
        ),
        GoRoute(
          path: '/notices/detail',
          builder: (context, state) =>
              NoticeDetailScreen(notice: state.extra as Notice?),
        ),
        GoRoute(
          path: '/gallery/photos',
          builder: (context, state) =>
              AlbumPhotosScreen(album: state.extra as Album?),
        ),
        GoRoute(
          path: '/trustee',
          builder: (context, state) => const TrusteeScreen(),
        ),
        GoRoute(
          path: '/office-bearers',
          builder: (context, state) => const OfficeBearersScreen(),
        ),
        GoRoute(
          path: '/videos',
          builder: (context, state) => const VideosScreen(),
        ),
        GoRoute(
          path: '/contact',
          builder: (context, state) => const ContactScreen(),
        ),
        for (final screen in pendingScreens)
          GoRoute(
            path: screen.path,
            builder: (context, state) => PlaceholderScreen(
              title: screen.module(AppLocalizations.of(context)),
              subtitle: screen.name(AppLocalizations.of(context)),
            ),
          ),
      ],
    );
  }

  /// Returns where to go instead of [location], or `null` to stay.
  @visibleForTesting
  static String? redirectFor(
    AuthState auth, {
    required bool hasLanguage,
    required String location,
    bool appReady = true,
  }) {
    final atSplash = location == RouteNames.splash;
    // Version check still running, or this version is no longer accepted.
    if (!appReady) return atSplash ? null : RouteNames.splash;
    // Stay on the splash screen until the saved session has been checked.
    if (auth is AuthInitial || (auth is AuthLoading && atSplash)) {
      return atSplash ? null : RouteNames.splash;
    }
    // A sign-in or sign-out is in progress; decide when it finishes.
    if (auth is AuthLoading) return null;

    final user = auth is AuthAuthenticated ? auth.user : null;
    final home = switch (user) {
      null => RouteNames.guestHome,
      _ when Access.member.allows(user) => RouteNames.memberHome,
      _ => RouteNames.matrimony,
    };

    if (atSplash) return hasLanguage ? home : RouteNames.language;
    if (location == RouteNames.login) return user == null ? null : home;
    if (accessFor(location).allows(user)) return null;
    return user == null ? RouteNames.login : home;
  }

  /// Also used by screens to hide what the user may not open.
  static Access accessFor(String location) {
    const tabs = {
      RouteNames.memberHome: Access.member,
      RouteNames.matrimony: Access.matrimony,
      RouteNames.memberEvents: Access.member,
      RouteNames.menu: Access.matrimony,
      RouteNames.myProfile: Access.matrimony,
      RouteNames.editProfile: Access.matrimony,
      RouteNames.membershipPay: Access.matrimony,
      RouteNames.membershipResult: Access.matrimony,
      RouteNames.membershipStatus: Access.matrimony,
      '/directory': Access.member,
      '/directory/city': Access.member,
      '/directory/officer': Access.member,
      '/directory/search': Access.member,
      '/benefits': Access.approvedMember,
      '/benefits/detail': Access.approvedMember,
      '/settings': Access.matrimony,
      '/settings/delete-account': Access.matrimony,
    };
    for (final screen in pendingScreens) {
      if (screen.path == location) return screen.access;
    }
    return tabs[location] ?? Access.public;
  }

  static StatefulShellRoute _guestShell() {
    return StatefulShellRoute.indexedStack(
      builder: (context, state, shell) {
        final l = AppLocalizations.of(context);
        return _GuestShell(shell: shell, l10n: l);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteNames.guestHome,
              builder: (context, state) => BlocProvider<GuestHomeCubit>(
                // A new language means new content from the server.
                key: ValueKey(Localizations.localeOf(context)),
                create: (_) => sl<GuestHomeCubit>()..load(),
                child: const GuestHomeScreen(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteNames.guestNotices,
              builder: (context, state) => const NoticesScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteNames.guestGallery,
              builder: (context, state) => const GalleryScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteNames.guestEvents,
              builder: (context, state) => const EventsScreen(),
            ),
          ],
        ),
      ],
    );
  }

  static StatefulShellRoute _memberShell() {
    return StatefulShellRoute.indexedStack(
      builder: (context, state, shell) {
        final l = AppLocalizations.of(context);
        final auth = context.watch<AuthBloc>().state;
        final nonMember =
            auth is AuthAuthenticated && !Access.member.allows(auth.user);
        return TabShell(
          shell: shell,
          homeIndex: nonMember ? 1 : 0,
          // Home and Events are for members.
          visibleTabs: nonMember ? const [1, 3] : null,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              label: l.navHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.favorite_outline),
              label: l.navMatrimony,
            ),
            NavigationDestination(
              icon: const Icon(Icons.event_outlined),
              label: l.navEvents,
            ),
            NavigationDestination(
              icon: const Icon(Icons.menu),
              label: l.navMenu,
            ),
          ],
        );
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteNames.memberHome,
              builder: (context, state) => BlocProvider<GuestHomeCubit>(
                // A new language means new content from the server.
                key: ValueKey(Localizations.localeOf(context)),
                create: (_) => sl<GuestHomeCubit>()..load(),
                child: const MemberHomeScreen(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteNames.matrimony,
              builder: (context, state) => const MatrimonyScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteNames.memberEvents,
              builder: (context, state) => const EventsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteNames.menu,
              builder: (context, state) => const MenuScreen(),
            ),
          ],
        ),
      ],
    );
  }
}

/// Guest tabs plus a Login entry, which opens the login screen on top.
class _GuestShell extends StatelessWidget {
  const _GuestShell({required this.shell, required this.l10n});

  final StatefulNavigationShell shell;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return BackToHomeScope(
      shell: shell,
      child: Scaffold(
        body: shell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: shell.currentIndex,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              label: l10n.navHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.campaign_outlined),
              label: l10n.navNotices,
            ),
            NavigationDestination(
              icon: const Icon(Icons.photo_library_outlined),
              label: l10n.navGallery,
            ),
            NavigationDestination(
              icon: const Icon(Icons.event_outlined),
              label: l10n.navEvents,
            ),
            NavigationDestination(
              icon: const Icon(Icons.login),
              label: l10n.navLogin,
            ),
          ],
          onDestinationSelected: (i) => i == 4
              ? context.push(RouteNames.login)
              : shell.goBranch(i, initialLocation: i == shell.currentIndex),
        ),
      ),
    );
  }
}

class _GoRouterRefreshStream extends ChangeNotifier {
  _GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
