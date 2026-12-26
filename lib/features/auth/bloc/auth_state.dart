import 'package:equatable/equatable.dart';

import '../../../core/error/failures.dart';

import '../models/otp_info.dart';
import '../models/user_model.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

final class AuthLoading extends AuthState {
  const AuthLoading();
}

final class AuthOtpSent extends AuthState {
  const AuthOtpSent(this.mobile, [this.info = const OtpInfo()]);

  final String mobile;
  final OtpInfo info;

  @override
  List<Object?> get props => [mobile, info];
}

/// A new number passed the OTP check and has to register.
final class AuthPhoneVerified extends AuthState {
  const AuthPhoneVerified(this.mobile);

  final String mobile;

  @override
  List<Object?> get props => [mobile];
}

final class AuthAuthenticated extends AuthState {
  const AuthAuthenticated(this.user);

  final UserModel user;

  @override
  List<Object?> get props => [user];
}

final class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

final class AuthFailure extends AuthState {
  const AuthFailure(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
