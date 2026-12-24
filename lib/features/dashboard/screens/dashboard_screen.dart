import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_indicator.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_event.dart';
import '../../auth/bloc/auth_state.dart';
import '../bloc/dashboard_bloc.dart';
import '../bloc/dashboard_event.dart';
import '../bloc/dashboard_state.dart';
import '../widgets/dashboard_summary_card.dart';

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

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            tooltip: 'Sign Out',
            onPressed: () {
              context.read<AuthBloc>().add(const AuthLogoutRequested());
            },
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          return switch (state) {
            DashboardInitial() || DashboardLoading() =>
              const AppLoadingIndicator(message: 'Loading dashboard...'),
            DashboardFailure(message: final message) => AppErrorView(
              message: message,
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
                      'Welcome, $userName',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                  ],
                  DashboardSummaryCard(
                    title: 'Total Members',
                    value: '${data.totalMembers}',
                    icon: Icons.groups_rounded,
                  ),
                  const SizedBox(height: 12),
                  DashboardSummaryCard(
                    title: 'Active Programs',
                    value: '${data.activePrograms}',
                    icon: Icons.event_available_rounded,
                    accentColor: AppColors.success,
                  ),
                  const SizedBox(height: 12),
                  DashboardSummaryCard(
                    title: 'Pending Requests',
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
