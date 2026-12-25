import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/localization/failure_message.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_indicator.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_state.dart';
import '../../auth/widgets/logout_button.dart';
import '../bloc/dashboard_bloc.dart';
import '../bloc/dashboard_event.dart';
import '../bloc/dashboard_state.dart';
import '../widgets/dashboard_summary_card.dart';
import '../../../l10n/app_localizations.dart';

/// Main dashboard screen displaying overview metrics from [DashboardBloc].
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    context.read<DashboardBloc>().add(const DashboardLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthBloc>().state;
    final userName = authState is AuthAuthenticated
        ? authState.user.name
        : null;

    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.appName), actions: const [LogoutButton()]),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          return switch (state) {
            DashboardInitial() || DashboardLoading() => AppLoadingIndicator(
              message: l.loadingDashboard,
            ),
            DashboardFailure(failure: final failure) => AppErrorView(
              message: failureMessage(l, failure),
              onRetry: () {
                context.read<DashboardBloc>().add(
                  const DashboardRefreshRequested(),
                );
              },
            ),
            DashboardLoaded(data: final data) => RefreshIndicator(
              onRefresh: () async {
                context.read<DashboardBloc>().add(
                  const DashboardRefreshRequested(),
                );
              },
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  if (userName != null && userName.isNotEmpty) ...[
                    Text(
                      l.welcomeUser(userName),
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                  ],
                  DashboardSummaryCard(
                    title: l.totalMembers,
                    value: '${data.totalMembers}',
                    icon: Icons.groups_rounded,
                  ),
                  const SizedBox(height: 12),
                  DashboardSummaryCard(
                    title: l.activePrograms,
                    value: '${data.activePrograms}',
                    icon: Icons.event_available_rounded,
                    accentColor: AppColors.success,
                  ),
                  const SizedBox(height: 12),
                  DashboardSummaryCard(
                    title: l.pendingRequests,
                    value: '${data.pendingRequests}',
                    icon: Icons.pending_actions_rounded,
                    accentColor: AppColors.warning,
                  ),
                ],
              ),
            ),
          };
        },
      ),
    );
  }
}
