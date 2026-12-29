import '../../auth/repository/auth_local_data_source.dart';
import '../models/membership.dart';
import 'membership_data_source.dart';

/// TEMPORARY: sample membership data for every build, until the screens are
/// connected to the API (asked for by Darpan, 29-12-2026). Nothing is sent to
/// the server, and the UPI ID is not a real one. Delete this file then.
class SampleMembershipDataSource implements MembershipDataSource {
  SampleMembershipDataSource(this._auth);

  final AuthLocalDataSource _auth;

  static const _fee = 1100;
  static const _upiId = 'club@examplebank';

  /// The payment "sent" since the app was opened.
  MembershipPayment? _sent;

  @override
  Future<Membership> getMembership() async {
    // An approved member sees a paid membership, anyone else can pay.
    if (_auth.getCachedUser()?.status == 'active') {
      return Membership(
        isMember: true,
        fee: _fee,
        upiId: _upiId,
        payment: MembershipPayment(
          amount: _fee,
          method: PaymentMethod.upi,
          transactionId: 'SAMPLE123456',
          status: PaymentStatus.success,
          receipt: 'JC-SAMPLE-0001',
          paidAt: DateTime(2026, 12, 1),
        ),
      );
    }
    return Membership(
      canPay: _sent == null,
      fee: _fee,
      upiId: _upiId,
      payment: _sent,
    );
  }

  @override
  Future<Membership> submitPayment(
    PaymentMethod method,
    String transactionId,
  ) async {
    _sent = MembershipPayment(
      amount: _fee,
      method: method,
      transactionId: transactionId,
      status: PaymentStatus.pending,
      paidAt: DateTime.now(),
    );
    return getMembership();
  }
}
