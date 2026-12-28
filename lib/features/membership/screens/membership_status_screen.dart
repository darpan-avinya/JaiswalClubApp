import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/format_date.dart';
import '../../../core/localization/format_money.dart';
import '../../../core/router/route_names.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_button.dart';
import '../models/membership.dart';
import '../widgets/membership_labels.dart';
import '../widgets/membership_view.dart';
import '../widgets/summary_card.dart';

/// Where the membership stands, with the receipt once there is one.
class MembershipStatusScreen extends StatelessWidget {
  const MembershipStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.screenMembershipStatus)),
      body: MembershipView(
        builder: (context, membership) {
          final theme = Theme.of(context);
          final colors = theme.colorScheme;
          final payment = membership.payment;
          final (icon, title) = membership.isMember
              ? (Icons.verified_outlined, l.lifetimeMember)
              : switch (payment?.status) {
                  PaymentStatus.pending => (
                    Icons.hourglass_top_rounded,
                    l.paymentWaiting,
                  ),
                  PaymentStatus.failed => (
                    Icons.error_outline,
                    l.paymentNotReceived,
                  ),
                  _ => (Icons.card_membership_outlined, l.notMemberYet),
                };
          return [
            Card(
              color: colors.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(icon, size: 48, color: colors.onPrimaryContainer),
                    const SizedBox(height: 8),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineMedium,
                    ),
                  ],
                ),
              ),
            ),
            if (payment != null)
              SummaryCard(
                rows: [
                  if (payment.receipt.isNotEmpty)
                    (l.receiptNumber, payment.receipt),
                  (l.amountLabel, formatRupees(context, payment.amount)),
                  (l.paidByLabel, methodName(l, payment.method)),
                  (l.transactionNumber, payment.transactionId),
                  if (payment.paidAt != null)
                    (l.dateLabel, formatDate(context, payment.paidAt)),
                  (l.statusLabel, statusName(l, payment.status)),
                ],
              ),
            if (membership.canPay) ...[
              const SizedBox(height: 12),
              AppButton(
                label: l.becomeMemberTitle,
                onPressed: () => context.push(RouteNames.membershipPlans),
              ),
            ],
          ];
        },
      ),
    );
  }
}
