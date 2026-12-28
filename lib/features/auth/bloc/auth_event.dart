import 'dart:async';

import 'package:equatable/equatable.dart';

import '../models/user_model.dart';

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
  const AuthOtpSubmitted({
    required this.mobile,
    required this.otp,
    this.purpose = 'login',
  });

  final String mobile;
  final String otp;
  final String purpose;

  @override
  List<Object?> get props => [mobile, otp, purpose];
}

/// Dispatched when the user triggers sign-out.
final class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

/// The account is gone and the saved session with it; no logout call is made.
final class AuthAccountDeleted extends AuthEvent {
  const AuthAccountDeleted();
}

/// Dispatched when an API call returns 401 Unauthorized.
final class AuthSessionExpired extends AuthEvent {
  const AuthSessionExpired();
}

/// The user's details changed: registered, or the profile was saved.
final class AuthUserUpdated extends AuthEvent {
  const AuthUserUpdated(this.user);

  final UserModel user;

  @override
  List<Object?> get props => [user];
}

/// Dispatched to read the latest details of the signed-in user.
final class AuthRefreshRequested extends AuthEvent {
  const AuthRefreshRequested({this.done});

  /// Completed when the server has answered, or could not.
  final Completer<void>? done;
}

/// Tells the server which language to write notifications in.
final class AuthLanguageChanged extends AuthEvent {
  const AuthLanguageChanged(this.code);

  final String code;

  @override
  List<Object?> get props => [code];
}
