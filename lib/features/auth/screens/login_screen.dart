import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/localization/failure_message.dart';
import '../../../core/router/route_names.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/login_form.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_snack_bar.dart';

/// Sign-in screen backed by [AuthBloc].
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  /// Set once an OTP has been sent; shows the OTP step.
  String? _mobile;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            // Login is pushed over the guest tabs, where the router's redirect
            // does not see it. Splash sends a signed-in user to their home.
            if (state is AuthAuthenticated) context.go(RouteNames.splash);
            if (state is AuthOtpSent) setState(() => _mobile = state.mobile);
            if (state is AuthFailure) {
              AppSnackBar.show(
                context,
                failureMessage(AppLocalizations.of(context), state.failure),
                type: AppSnackType.error,
              );
            }
          },
          builder: (context, state) {
            final isLoading = state is AuthLoading;
            final mobile = _mobile;
            final bloc = context.read<AuthBloc>();
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(
                        Icons.volunteer_activism_rounded,
                        size: 52,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        AppLocalizations.of(context)
                            .welcomeTo(AppLocalizations.of(context).appName),
                        style: textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppLocalizations.of(context).signInToContinue,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: mobile == null
                              ? MobileForm(
                                  isLoading: isLoading,
                                  onSubmit: (value) =>
                                      bloc.add(AuthOtpRequested(value)),
                                )
                              : OtpForm(
                                  mobile: mobile,
                                  isLoading: isLoading,
                                  onSubmit: (otp) => bloc.add(
                                    AuthOtpSubmitted(mobile: mobile, otp: otp),
                                  ),
                                  onResend: () =>
                                      bloc.add(AuthOtpRequested(mobile)),
                                  onChangeNumber: () =>
                                      setState(() => _mobile = null),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
