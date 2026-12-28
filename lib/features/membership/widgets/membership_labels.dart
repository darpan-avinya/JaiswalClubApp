import '../../../l10n/app_localizations.dart';
import '../models/membership.dart';

String methodName(AppLocalizations l, PaymentMethod method) => switch (method) {
  PaymentMethod.upi => l.methodUpi,
  PaymentMethod.card => l.methodCard,
  PaymentMethod.netBanking => l.methodNetBanking,
};

String statusName(AppLocalizations l, PaymentStatus status) => switch (status) {
  PaymentStatus.pending => l.paymentWaiting,
  PaymentStatus.success => l.paymentConfirmed,
  PaymentStatus.failed => l.paymentNotReceived,
};
