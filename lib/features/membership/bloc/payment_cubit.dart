import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../models/membership.dart';
import '../repository/membership_repository.dart';

class PaymentState extends Equatable {
  const PaymentState({this.sending = false, this.failure, this.sent});

  final bool sending;
  final Failure? failure;

  /// The membership after the office received the payment details.
  final Membership? sent;

  @override
  List<Object?> get props => [sending, failure, sent];
}

/// Sends the transaction number of a payment.
class PaymentCubit extends Cubit<PaymentState> {
  PaymentCubit(this._repository) : super(const PaymentState());

  final MembershipRepository _repository;

  Future<void> submit(PaymentMethod method, String transactionId) async {
    if (state.sending) return;
    emit(const PaymentState(sending: true));
    final result = await _repository.submitPayment(method, transactionId);
    if (isClosed) return;
    emit(switch (result) {
      Success(:final data) => PaymentState(sent: data),
      ErrorResult(:final failure) => PaymentState(failure: failure),
    });
  }
}
