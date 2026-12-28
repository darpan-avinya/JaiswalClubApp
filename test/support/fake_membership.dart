import 'package:jaiswal_club/features/membership/models/membership.dart';
import 'package:jaiswal_club/features/membership/repository/membership_data_source.dart';

/// A sample office: the fee is open until a payment has been sent. Used by tests
/// and by preview_main.dart only.
class MembershipMockDataSource implements MembershipDataSource {
  Membership _now = const Membership(
    canPay: true,
    fee: 1100,
    upiId: 'club@examplebank',
  );

  @override
  Future<Membership> getMembership() async => _now;

  @override
  Future<Membership> submitPayment(
    PaymentMethod method,
    String transactionId,
  ) async => _now = Membership(
    fee: _now.fee,
    upiId: _now.upiId,
    payment: MembershipPayment(
      amount: _now.fee,
      method: method,
      transactionId: transactionId,
      status: PaymentStatus.pending,
      paidAt: DateTime(2027, 1, 5),
    ),
  );
}
