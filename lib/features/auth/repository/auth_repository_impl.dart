import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../../../core/network/network_info.dart';
import '../../profile/models/profile_form_data.dart';
import '../models/auth_response_model.dart';
import '../models/login_request_model.dart';
import '../models/otp_info.dart';
import '../models/user_model.dart';
import 'auth_local_data_source.dart';
import 'auth_remote_data_source.dart';
import 'auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({
    required this._remoteDataSource,
    required this._localDataSource,
    required this._networkInfo,
  });

  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;
  final NetworkInfo _networkInfo;

  @override
  Future<Result<OtpInfo>> sendOtp(String mobile) =>
      _online(() => _remoteDataSource.sendOtp(mobile));

  @override
  Future<Result<UserModel?>> verifyOtp({
    required String mobile,
    required String otp,
    String purpose = OtpInfo.login,
  }) => _online(() async {
    final session = await _remoteDataSource.verifyOtp(
      LoginRequestModel(mobile: mobile, otp: otp, purpose: purpose),
    );
    return session == null ? null : _keep(session);
  });

  @override
  Future<Result<UserModel>> register({
    required String mobile,
    required ProfileFormData data,
  }) => _online(
    () async => _keep(await _remoteDataSource.register(mobile, data)),
  );

  @override
  Future<Result<void>> setLanguage(String code) =>
      _online(() => _remoteDataSource.setLanguage(code));

  @override
  Future<Result<void>> deleteAccount() => _online(() async {
    await _remoteDataSource.deleteAccount();
    await _localDataSource.clearSession();
  });

  Future<Result<T>> _online<T>(Future<T> Function() action) async {
    if (!await _networkInfo.isConnected) {
      return const ErrorResult(NetworkFailure(message: ''));
    }
    try {
      return Success(await action());
    } on AppException catch (e) {
      return ErrorResult(Failure.fromException(e));
    }
  }

  Future<UserModel> _keep(AuthResponseModel session) async {
    final refreshToken = session.refreshToken;
    if (refreshToken != null) {
      await _localDataSource.saveRefreshToken(refreshToken);
    }
    await _localDataSource.saveToken(
      session.accessToken,
      expiresAt: session.expiresAt,
    );
    await _localDataSource.saveUser(session.user);
    return session.user;
  }

  @override
  Future<Result<UserModel?>> checkAuthStatus() async {
    try {
      final token = await _localDataSource.getAccessToken();
      if (token == null || token.isEmpty) {
        return const Success(null);
      }

      if (await _networkInfo.isConnected) {
        final user = await _remoteDataSource.getProfile();
        await _localDataSource.saveUser(user);
        return Success(user);
      }

      final cachedUser = _localDataSource.getCachedUser();
      return Success(cachedUser);
    } on UnauthorizedException {
      await _localDataSource.clearSession();
      return const Success(null);
    } on AppException catch (e) {
      final cachedUser = _localDataSource.getCachedUser();
      if (cachedUser != null) {
        return Success(cachedUser);
      }
      return ErrorResult(Failure.fromException(e));
    }
  }

  @override
  Future<Result<void>> logout() async {
    try {
      if (await _networkInfo.isConnected) {
        await _remoteDataSource.logout();
      }
    } on AppException {
      // Always clear local session even if the remote logout call fails.
    } finally {
      await _localDataSource.clearSession();
    }
    return const Success(null);
  }
}
