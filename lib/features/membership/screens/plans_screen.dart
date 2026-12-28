import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/format_money.dart';
import '../../../core/router/route_names.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_button.dart';
import '../widgets/membership_view.dart';

/// The office offers one plan: lifetime membership.
class PlansScreen extends StatelessWidget {
  const PlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.screenMembershipPlans)),
      body: MembershipView(
        builder: (context, membership) {
          final theme = Theme.of(context);
          final colors = theme.colorScheme;
          return [
            Card(
              color: colors.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      l.becomeMemberTitle,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(l.memberBenefitsLine, textAlign: TextAlign.center),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l.lifetimeMembership,
                      style: theme.textTheme.titleLarge,
                    ),
                    Text(
                      formatRupees(context, membership.fee),
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: colors.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('✓ ${l.allMemberFeatures}'),
                    Text('✓ ${l.moduleBenefits}'),
                    const SizedBox(height: 16),
                    AppButton(
                      label: l.choosePlan,
                      onPressed: membership.canPay
                          ? () => context.push(RouteNames.membershipPay)
                          : null,
                    ),
                  ],
                ),
              ),
            ),
            if (!membership.canPay)
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  membership.isMember
                      ? l.alreadyMember
                      : membership.isWaiting
                      ? l.paymentWaitingNote
                      : l.paymentsClosed,
                  textAlign: TextAlign.center,
                ),
              ),
          ];
        },
      ),
    );
  }
}
