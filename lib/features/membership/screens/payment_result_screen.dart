import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/format_money.dart';
import '../../../core/router/route_names.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_button.dart';
import '../models/membership.dart';
import '../widgets/membership_labels.dart';
import '../widgets/summary_card.dart';

/// Shown right after the transaction number has been sent.
class PaymentResultScreen extends StatelessWidget {
  const PaymentResultScreen({super.key, required this.membership});

  final Membership membership;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final payment = membership.payment;
    return Scaffold(
      appBar: AppBar(title: Text(l.screenMembershipResult)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 24),
          Icon(
            Icons.hourglass_top_rounded,
            size: 72,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(height: 16),
          Text(
            l.paymentSentTitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(l.officeConfirmsNote, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          if (payment != null)
            SummaryCard(
              rows: [
                (l.amountLabel, formatRupees(context, payment.amount)),
                (l.paidByLabel, methodName(l, payment.method)),
                (l.transactionNumber, payment.transactionId),
              ],
            ),
          const SizedBox(height: 16),
          AppButton(
            label: l.viewStatus,
            onPressed: () =>
                context.pushReplacement(RouteNames.membershipStatus),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => context.go(RouteNames.memberHome),
            child: Text(l.goHome),
          ),
        ],
      ),
    );
  }
}
