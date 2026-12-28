import 'package:equatable/equatable.dart';

enum PaymentMethod { upi, card, netBanking }

enum PaymentStatus { pending, success, failed }

/// What the member has sent to the office, and what the office said.
class MembershipPayment extends Equatable {
  const MembershipPayment({
    required this.amount,
    required this.method,
    required this.transactionId,
    required this.status,
    this.receipt = '',
    this.paidAt,
  });

  final num amount;
  final PaymentMethod method;
  final String transactionId;
  final PaymentStatus status;

  /// Given once the office has confirmed the money.
  final String receipt;
  final DateTime? paidAt;

  @override
  List<Object?> get props => [
    amount,
    method,
    transactionId,
    status,
    receipt,
    paidAt,
  ];
}

/// The member's standing, the fee and where to pay it.
class Membership extends Equatable {
  const Membership({
    this.isMember = false,
    this.canPay = false,
    this.fee = 0,
    this.upiId = '',
    this.payment,
  });

  final bool isMember;
  final bool canPay;
  final num fee;
  final String upiId;

  /// The latest payment sent, if any.
  final MembershipPayment? payment;

  /// Nothing to show: the office has set nothing up.
  bool get isEmpty => !isMember && fee == 0 && payment == null;

  bool get isWaiting => payment?.status == PaymentStatus.pending;

  @override
  List<Object?> get props => [isMember, canPay, fee, upiId, payment];
}
