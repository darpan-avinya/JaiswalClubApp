import 'package:equatable/equatable.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// Dispatched on app launch to verify existing session state.
final class AuthCheckRequested extends AuthEvent {
  const AuthCheckRequested();
}

/// Dispatched to send (or resend) an OTP to [mobile].
final class AuthOtpRequested extends AuthEvent {
  const AuthOtpRequested(this.mobile);

  final String mobile;

  @override
  List<Object?> get props => [mobile];
}

/// Dispatched when the user submits the OTP.
final class AuthOtpSubmitted extends AuthEvent {
  const AuthOtpSubmitted({required this.mobile, required this.otp});

  final String mobile;
  final String otp;

  @override
  List<Object?> get props => [mobile, otp];
}

/// Dispatched when the user triggers sign-out.
final class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

/// Dispatched when an API call returns 401 Unauthorized.
final class AuthSessionExpired extends AuthEvent {
  const AuthSessionExpired();
}
