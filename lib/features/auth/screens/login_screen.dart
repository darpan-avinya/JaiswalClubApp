import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/failure_message.dart';
import '../../../core/router/route_names.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../models/otp_info.dart';
import '../widgets/login_form.dart';
import '../widgets/login_layout.dart';

/// Sign-in screen backed by [AuthBloc]. A new number continues to
/// registration.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  /// Set once an OTP has been sent; shows the OTP step.
  AuthOtpSent? _sent;

  void _leave() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(RouteNames.guestHome);
    }
  }

  void _onState(BuildContext context, AuthState state) {
    // Registration sits on top of this screen and handles its own states.
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
    switch (state) {
      case AuthAuthenticated(:final user):
        // Login is pushed over the guest tabs, where the router's redirect
        // does not see it. Splash sends a signed-in user to their home.
        final router = GoRouter.of(context)..go(RouteNames.splash);
        // Users added by an admin have not filled in their profile yet.
        if (user.profile == null) {
          WidgetsBinding.instance.addPostFrameCallback(
            (_) => router.push(RouteNames.editProfile),
          );
        }
      case AuthOtpSent():
        setState(() => _sent = state);
      case AuthPhoneVerified(:final mobile):
        setState(() => _sent = null);
        context.push(RouteNames.register, extra: mobile);
      case AuthFailure(:final failure):
        AppSnackBar.show(
          context,
          failureMessage(AppLocalizations.of(context), failure),
          type: AppSnackType.error,
        );
      case AuthInitial() || AuthLoading() || AuthUnauthenticated():
    }
  }

  @override
  Widget build(BuildContext context) {
    final sent = _sent;
    // Back on the OTP step returns to the mobile number.
    return PopScope(
      canPop: sent == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _sent = null);
      },
      child: Scaffold(
        body: BlocConsumer<AuthBloc, AuthState>(
          listener: _onState,
          builder: (context, state) {
            final isLoading = state is AuthLoading;
            final bloc = context.read<AuthBloc>();
            return LoginLayout(
              compact: sent != null,
              onBack: sent == null
                  ? _leave
                  : () => setState(() => _sent = null),
              child: sent == null
                  ? MobileForm(
                      isLoading: isLoading,
                      onSubmit: (mobile) => bloc.add(AuthOtpRequested(mobile)),
                      onGuest: _leave,
                    )
                  : OtpForm(
                      mobile: sent.mobile,
                      info: sent.info,
                      isLoading: isLoading,
                      onSubmit: (otp) => bloc.add(
                        AuthOtpSubmitted(
                          mobile: sent.mobile,
                          otp: otp,
                          purpose: sent.info.purpose == OtpInfo.register
                              ? OtpInfo.register
                              : OtpInfo.login,
                        ),
                      ),
                      onResend: () => bloc.add(AuthOtpRequested(sent.mobile)),
                      onChangeNumber: () => setState(() => _sent = null),
                    ),
            );
          },
        ),
      ),
    );
  }
}
