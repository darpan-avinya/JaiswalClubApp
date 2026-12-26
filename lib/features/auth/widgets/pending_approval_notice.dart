import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

/// Tells a member that the admin has not approved the account yet, and lets
/// them ask the server again. Takes no space for anyone else.
class PendingApprovalNotice extends StatefulWidget {
  const PendingApprovalNotice({super.key});

  @override
  State<PendingApprovalNotice> createState() => _PendingApprovalNoticeState();
}

class _PendingApprovalNoticeState extends State<PendingApprovalNotice> {
  bool _checking = false;

  static bool _isPending(AuthState state) =>
      state is AuthAuthenticated && state.user.status == 'pending';

  Future<void> _check() async {
    final bloc = context.read<AuthBloc>();
    final done = Completer<void>();
    setState(() => _checking = true);
    bloc.add(AuthRefreshRequested(done: done));
    await done.future;
    // Once approved, this notice is gone.
    if (!mounted) return;
    setState(() => _checking = false);
    if (_isPending(bloc.state)) {
      AppSnackBar.show(context, AppLocalizations.of(context).stillPending);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isPending(context.watch<AuthBloc>().state)) {
      return const SizedBox.shrink();
    }
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      color: Color.alphaBlend(
        theme.colorScheme.secondary.withValues(alpha: 0.25),
        theme.colorScheme.surface,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.hourglass_top),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.statusPending,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(l.pendingMessage),
            const SizedBox(height: 12),
            AppButton(
              label: l.checkAgain,
              isLoading: _checking,
              onPressed: _check,
            ),
          ],
        ),
      ),
    );
  }
}
