import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_state.dart';
import '../../auth/widgets/logout_button.dart';
import '../../auth/widgets/pending_approval_notice.dart';

/// Stands in until Member Home is built: the signed-in user's name only, as
/// the API has nothing else for this screen yet.
class MemberHomeScreen extends StatelessWidget {
  const MemberHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final auth = context.watch<AuthBloc>().state;
    return Scaffold(
      appBar: AppBar(title: Text(l.appName), actions: const [LogoutButton()]),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (auth is AuthAuthenticated)
            Text(
              l.welcomeUser(auth.user.name),
              style: Theme.of(context).textTheme.titleLarge,
            ),
          const SizedBox(height: 16),
          const PendingApprovalNotice(),
          Text(l.comingSoon),
        ],
      ),
    );
  }
}
