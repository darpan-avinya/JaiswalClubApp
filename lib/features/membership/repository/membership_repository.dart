import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../models/membership.dart';
import 'membership_data_source.dart';

abstract class MembershipRepository {
  Future<Result<Membership>> getMembership();
  Future<Result<Membership>> submitPayment(
    PaymentMethod method,
    String transactionId,
  );
}

class MembershipRepositoryImpl implements MembershipRepository {
  const MembershipRepositoryImpl(this._source);

  final MembershipDataSource _source;

  Future<Result<T>> _run<T>(Future<T> Function() request) async {
    try {
      return Success(await request());
    } on AppException catch (e) {
      return ErrorResult(Failure.fromException(e));
    }
  }

  @override
  Future<Result<Membership>> getMembership() => _run(_source.getMembership);

  @override
  Future<Result<Membership>> submitPayment(
    PaymentMethod method,
    String transactionId,
  ) => _run(() => _source.submitPayment(method, transactionId));
}
