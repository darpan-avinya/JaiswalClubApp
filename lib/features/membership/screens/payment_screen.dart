import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/failure_message.dart';
import '../../../core/localization/format_money.dart';
import '../../../core/router/route_names.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_state.dart';
import '../bloc/payment_cubit.dart';
import '../models/membership.dart';
import '../widgets/membership_labels.dart';
import '../widgets/membership_view.dart';
import '../widgets/summary_card.dart';

/// Pay in a UPI app or at the bank, then send the transaction number here.
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _form = GlobalKey<FormState>();
  final _transaction = TextEditingController();
  PaymentMethod _method = PaymentMethod.upi;

  @override
  void dispose() {
    _transaction.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    context.read<PaymentCubit>().submit(_method, _transaction.text.trim());
  }

  Future<void> _copy(String upiId) async {
    final message = AppLocalizations.of(context).upiCopied;
    await Clipboard.setData(ClipboardData(text: upiId));
    if (!mounted) return;
    AppSnackBar.show(context, message, type: AppSnackType.success);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final auth = context.watch<AuthBloc>().state;
    final name = auth is AuthAuthenticated ? auth.user.name : '';

    return BlocListener<PaymentCubit, PaymentState>(
      listener: (context, state) {
        final failure = state.failure;
        if (failure != null) {
          AppSnackBar.show(
            context,
            failureMessage(l, failure),
            type: AppSnackType.error,
          );
        }
        if (state.sent case final sent?) {
          context.pushReplacement(RouteNames.membershipResult, extra: sent);
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l.screenMembershipPay)),
        body: MembershipView(
          builder: (context, membership) {
            final theme = Theme.of(context);
            if (!membership.canPay) {
              return [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 48),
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
            }
            final fee = formatRupees(context, membership.fee);
            return [
              SummaryCard(
                rows: [
                  (l.planLabel, l.lifetimeMembership),
                  if (name.isNotEmpty) (l.nameLabel, name),
                  (l.totalLabel, fee),
                ],
              ),
              const SizedBox(height: 16),
              Text(l.payStepOne(fee), style: theme.textTheme.titleMedium),
              Card(
                child: ListTile(
                  title: Text(membership.upiId),
                  subtitle: Text(l.upiIdLabel),
                  trailing: IconButton(
                    tooltip: l.copy,
                    icon: const Icon(Icons.copy_outlined),
                    onPressed: () => _copy(membership.upiId),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(l.payStepTwo, style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  for (final method in PaymentMethod.values)
                    ChoiceChip(
                      label: Text(methodName(l, method)),
                      selected: _method == method,
                      onSelected: (_) => setState(() => _method = method),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Form(
                key: _form,
                child: AppTextField(
                  controller: _transaction,
                  label: l.transactionNumber,
                  isRequired: true,
                  textInputAction: TextInputAction.done,
                  validator: (value) => (value ?? '').trim().isEmpty
                      ? l.transactionRequired
                      : null,
                ),
              ),
              const SizedBox(height: 16),
              BlocBuilder<PaymentCubit, PaymentState>(
                builder: (context, state) => AppButton(
                  label: l.submitPayment,
                  isLoading: state.sending,
                  onPressed: _submit,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l.officeConfirmsNote,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
            ];
          },
        ),
      ),
    );
  }
}
