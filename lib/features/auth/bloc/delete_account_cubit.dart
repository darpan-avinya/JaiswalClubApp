import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../models/otp_info.dart';
import '../repository/auth_repository.dart';

class DeleteAccountState extends Equatable {
  const DeleteAccountState({
    this.otp,
    this.busy = false,
    this.failure,
    this.deleted = false,
  });

  /// Set once a code has been sent.
  final OtpInfo? otp;
  final bool busy;
  final Failure? failure;
  final bool deleted;

  @override
  List<Object?> get props => [otp, busy, failure, deleted];
}

/// Deletes the account after the owner of the phone enters an OTP. Kept apart
/// from AuthBloc, whose states move between screens.
class DeleteAccountCubit extends Cubit<DeleteAccountState> {
  DeleteAccountCubit(this._repository) : super(const DeleteAccountState());

  final AuthRepository _repository;

  Future<void> sendOtp(String mobile) async {
    final sent = state.otp;
    emit(DeleteAccountState(otp: sent, busy: true));
    emit(switch (await _repository.sendOtp(mobile)) {
      Success(:final data) => DeleteAccountState(otp: data),
      ErrorResult(:final failure) => DeleteAccountState(
        otp: sent,
        failure: failure,
      ),
    });
  }

  Future<void> delete({required String mobile, required String code}) async {
    final sent = state.otp;
    emit(DeleteAccountState(otp: sent, busy: true));
    // The API deletes without a code, so it is checked here first.
    final checked = await _repository.verifyOtp(mobile: mobile, otp: code);
    final result = switch (checked) {
      Success() => await _repository.deleteAccount(),
      ErrorResult(:final failure) => ErrorResult<void>(failure),
    };
    emit(switch (result) {
      Success() => const DeleteAccountState(deleted: true),
      ErrorResult(:final failure) => DeleteAccountState(
        otp: sent,
        failure: failure,
      ),
    });
  }
}
