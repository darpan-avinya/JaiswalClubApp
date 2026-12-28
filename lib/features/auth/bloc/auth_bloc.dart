import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/result.dart';
import '../repository/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({required this._authRepository}) : super(const AuthInitial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<AuthOtpRequested>(_onAuthOtpRequested);
    on<AuthOtpSubmitted>(_onAuthOtpSubmitted);
    on<AuthLogoutRequested>(_onAuthLogoutRequested);
    on<AuthSessionExpired>(_onAuthSessionExpired);
    on<AuthAccountDeleted>((event, emit) => emit(const AuthUnauthenticated()));
    on<AuthUserUpdated>((event, emit) => emit(AuthAuthenticated(event.user)));
    on<AuthRefreshRequested>(_onAuthRefreshRequested);
    // A failure is not shown: it is sent again at the next sign-in or start.
    on<AuthLanguageChanged>(
      (event, emit) => _authRepository.setLanguage(event.code),
    );
  }

  final AuthRepository _authRepository;

  /// The sign-out still waiting for the server, if any.
  Future<void>? _signingOut;

  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _authRepository.checkAuthStatus();
    switch (result) {
      case Success(data: final user):
        if (user != null) {
          emit(AuthAuthenticated(user));
        } else {
          emit(const AuthUnauthenticated());
        }
      case ErrorResult(failure: final failure):
        emit(AuthFailure(failure));
    }
  }

  Future<void> _onAuthOtpRequested(
    AuthOtpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    // Its clearing of the session must not come after a new sign-in.
    await _signingOut;
    final result = await _authRepository.sendOtp(event.mobile);
    switch (result) {
      case Success(data: final info):
        emit(AuthOtpSent(event.mobile, info));
      case ErrorResult(failure: final failure):
        emit(AuthFailure(failure));
    }
  }

  Future<void> _onAuthOtpSubmitted(
    AuthOtpSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    await _signingOut;
    final result = await _authRepository.verifyOtp(
      mobile: event.mobile,
      otp: event.otp,
      purpose: event.purpose,
    );
    switch (result) {
      case Success(data: final user):
        emit(
          user == null
              ? AuthPhoneVerified(event.mobile)
              : AuthAuthenticated(user),
        );
      case ErrorResult(failure: final failure):
        emit(AuthFailure(failure));
    }
  }

  Future<void> _onAuthLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    // Signed out at once: the server's answer can take long, and the login
    // screen must not show a loader meanwhile.
    final signingOut = _signingOut = _authRepository.logout();
    emit(const AuthUnauthenticated());
    await signingOut;
  }

  /// Quiet: the screen keeps showing what it has if this fails.
  Future<void> _onAuthRefreshRequested(
    AuthRefreshRequested event,
    Emitter<AuthState> emit,
  ) async {
    final result = await _authRepository.checkAuthStatus();
    if (state is AuthAuthenticated) {
      if (result case Success(data: final user?)) emit(AuthAuthenticated(user));
    }
    event.done?.complete();
  }

  void _onAuthSessionExpired(
    AuthSessionExpired event,
    Emitter<AuthState> emit,
  ) {
    emit(const AuthUnauthenticated());
  }
}
