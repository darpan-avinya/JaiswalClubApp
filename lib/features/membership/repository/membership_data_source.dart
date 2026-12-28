import '../../../core/error/exceptions.dart';
import '../models/membership.dart';

abstract class MembershipDataSource {
  Future<Membership> getMembership();

  /// Tells the office about a payment made outside the app.
  Future<Membership> submitPayment(PaymentMethod method, String transactionId);
}

/// Stands in until the screens are connected to the API: nothing to show and
/// nothing is sent.
class UnconnectedMembershipDataSource implements MembershipDataSource {
  const UnconnectedMembershipDataSource();

  @override
  Future<Membership> getMembership() async => const Membership();

  @override
  Future<Membership> submitPayment(
    PaymentMethod method,
    String transactionId,
  ) async => throw const ServerException(message: '');
}
