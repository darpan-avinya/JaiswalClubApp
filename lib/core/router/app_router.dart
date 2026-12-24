import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/bloc/auth_bloc.dart';
import '../../features/auth/bloc/auth_state.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/dashboard/bloc/dashboard_bloc.dart';
import '../../features/dashboard/screens/dashboard_screen.dart';
import '../di/injection_container.dart';
import 'route_names.dart';

/// Centralized GoRouter configuration driven by [AuthBloc] state.
abstract final class AppRouter {
  static GoRouter createRouter(AuthBloc authBloc) {
    return GoRouter(
      initialLocation: RouteNames.splash,
      refreshListenable: _GoRouterRefreshStream(authBloc.stream),
      redirect: (context, state) {
        final authState = authBloc.state;
        final location = state.matchedLocation;
        final isSplash = location == RouteNames.splash;
        final isLogin = location == RouteNames.login;

        if (authState is AuthAuthenticated) {
          return (isSplash || isLogin) ? RouteNames.dashboard : null;
        }

        if (authState is AuthUnauthenticated) {
          return isLogin ? null : RouteNames.login;
        }

        if (authState is AuthFailure) {
          return isSplash ? RouteNames.login : null;
        }

        return null;
      },
      routes: [
        GoRoute(
          path: RouteNames.splash,
          name: RouteNames.splashName,
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: RouteNames.login,
          name: RouteNames.loginName,
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: RouteNames.dashboard,
          name: RouteNames.dashboardName,
          builder: (context, state) => BlocProvider<DashboardBloc>(
            create: (_) => sl<DashboardBloc>(),
            child: const DashboardScreen(),
          ),
        ),
      ],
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
