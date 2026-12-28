import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/route_names.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_bottom_sheet.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';

/// Asks, then signs out. Used by every logout control.
Future<void> confirmLogout(BuildContext context) async {
  final l = AppLocalizations.of(context);
  final confirmed = await showAppConfirmSheet(
    context,
    icon: Icons.logout,
    title: l.logout,
    message: l.logoutConfirmMessage,
    confirmLabel: l.logout,
    destructive: true,
  );
  if (!confirmed || !context.mounted) return;
  final bloc = context.read<AuthBloc>();
  context.go(RouteNames.guestHome);
  bloc.add(const AuthLogoutRequested());
}

/// Logout icon for an app bar. Always asks before signing out.
class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: AppLocalizations.of(context).logout,
      icon: const Icon(Icons.logout),
      onPressed: () => confirmLogout(context),
    );
  }
}
