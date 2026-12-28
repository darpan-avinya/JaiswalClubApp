import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/localization/failure_message.dart';
import '../../../core/router/route_names.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_bottom_sheet.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_loading_indicator.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../bloc/delete_account_cubit.dart';

/// What will be lost, then an OTP, then a last confirmation.
class DeleteAccountScreen extends StatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
  final _code = TextEditingController();
  Timer? _timer;

  /// Seconds until another OTP may be asked for.
  int _wait = 0;

  @override
  void dispose() {
    _timer?.cancel();
    _code.dispose();
    super.dispose();
  }

  void _startTimer(int seconds) {
    _timer?.cancel();
    setState(() => _wait = seconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _wait--);
      if (_wait <= 0) timer.cancel();
    });
  }

  Future<void> _delete(String mobile) async {
    final l = AppLocalizations.of(context);
    final cubit = context.read<DeleteAccountCubit>();
    final code = _code.text;
    final confirmed = await showAppConfirmSheet(
      context,
      icon: Icons.delete_forever_outlined,
      title: l.deleteAccountQuestion,
      message: l.deleteAccountFinal,
      confirmLabel: l.deletePermanently,
      destructive: true,
    );
    if (confirmed) await cubit.delete(mobile: mobile, code: code);
  }

  void _onState(BuildContext context, DeleteAccountState state) {
    final l = AppLocalizations.of(context);
    final failure = state.failure;
    if (failure != null) {
      AppSnackBar.show(
        context,
        failureMessage(l, failure),
        type: AppSnackType.error,
      );
    } else if (state.deleted) {
      AppSnackBar.show(context, l.accountDeleted, type: AppSnackType.success);
      final bloc = context.read<AuthBloc>();
      context.go(RouteNames.guestHome);
      bloc.add(const AuthAccountDeleted());
    } else if (state.otp case final otp? when !state.busy) {
      _startTimer(otp.resendAfterSeconds);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final auth = context.watch<AuthBloc>().state;
    final mobile = auth is AuthAuthenticated ? auth.user.mobile : '';

    return BlocConsumer<DeleteAccountCubit, DeleteAccountState>(
      listener: _onState,
      builder: (context, state) {
        final cubit = context.read<DeleteAccountCubit>();
        // Leaving midway would hide whether the account was deleted.
        return PopScope(
          canPop: !state.busy,
          child: Scaffold(
            appBar: AppBar(title: Text(l.screenSettingsDeleteAccount)),
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  size: 56,
                  color: colors.error,
                ),
                const SizedBox(height: 12),
                Text(
                  l.deleteAccountQuestion,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  l.deleteAccountWarning,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      l.deleteAccountRecords,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (state.otp == null)
                  AppButton(
                    label: l.sendOtp,
                    isLoading: state.busy,
                    onPressed: mobile.isEmpty
                        ? null
                        : () => cubit.sendOtp(mobile),
                  )
                else ...[
                  Text(l.otpSentTo('+91 $mobile'), textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  AppTextField(
                    controller: _code,
                    label: l.enterOtp,
                    enabled: !state.busy,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(AppConstants.otpLength),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ListenableBuilder(
                    listenable: _code,
                    builder: (context, _) => FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: colors.error,
                        foregroundColor: colors.onError,
                      ),
                      onPressed:
                          state.busy ||
                              _code.text.length != AppConstants.otpLength
                          ? null
                          : () => _delete(mobile),
                      child: state.busy
                          ? const AppLoader(size: 28)
                          : Text(l.deletePermanently),
                    ),
                  ),
                  TextButton(
                    onPressed: state.busy || _wait > 0
                        ? null
                        : () => cubit.sendOtp(mobile),
                    child: Text(_wait > 0 ? l.resendIn(_wait) : l.resendOtp),
                  ),
                ],
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: state.busy
                      ? null
                      : () => context.go(RouteNames.menu),
                  child: Text(l.cancel),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
