import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/di/injection_container.dart';
import 'core/localization/locale_cubit.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/bloc/auth_bloc.dart';
import 'features/auth/bloc/auth_event.dart';
import 'features/auth/bloc/auth_state.dart';
import 'features/startup/bloc/startup_cubit.dart';
import 'l10n/app_localizations.dart';

/// Root application widget configuring theme, routing, and global BLoCs.
class JaiswalClubApp extends StatefulWidget {
  const JaiswalClubApp({super.key});

  @override
  State<JaiswalClubApp> createState() => _JaiswalClubAppState();
}

class _JaiswalClubAppState extends State<JaiswalClubApp> {
  late final AuthBloc _authBloc;
  late final StartupCubit _startup;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _authBloc = sl<AuthBloc>()..add(const AuthCheckRequested());
    _startup = sl<StartupCubit>()..check();
    _router = AppRouter.createRouter(_authBloc, sl<LocaleCubit>(), _startup);
  }

  @override
  void dispose() {
    _router.dispose();
    _startup.close();
    super.dispose();
  }

  void _sendLanguage() {
    final code = sl<LocaleCubit>().state?.languageCode;
    if (code != null) _authBloc.add(AuthLanguageChanged(code));
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>.value(value: _authBloc),
        BlocProvider<LocaleCubit>.value(value: sl<LocaleCubit>()),
      ],
      child: MultiBlocListener(
        // The server needs the language of a signed-in user for notifications:
        // sent after sign-in, at app start and when it is changed.
        listeners: [
          BlocListener<AuthBloc, AuthState>(
            listenWhen: (previous, current) =>
                previous is! AuthAuthenticated && current is AuthAuthenticated,
            listener: (context, _) => _sendLanguage(),
          ),
          BlocListener<LocaleCubit, Locale?>(
            listener: (context, _) {
              if (_authBloc.state is AuthAuthenticated) _sendLanguage();
            },
          ),
        ],
        child: BlocBuilder<LocaleCubit, Locale?>(
          builder: (context, locale) => MaterialApp.router(
            onGenerateTitle: (context) => AppLocalizations.of(context).appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            // The approved design is light only; no dark mode was proposed.
            themeMode: ThemeMode.light,
            locale: locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            routerConfig: _router,
          ),
        ),
      ),
    );
  }
}
