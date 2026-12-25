import '../../../core/config/app_config.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../../../core/network/network_info.dart';
import '../models/login_request_model.dart';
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
  Future<Result<void>> sendOtp(String mobile) async {
    if (!await _networkInfo.isConnected) {
      return const ErrorResult(NetworkFailure(message: ''));
    }
    try {
      await _remoteDataSource.sendOtp(mobile);
      return const Success(null);
    } on AppException catch (e) {
      return ErrorResult(Failure.fromException(e));
    }
  }

  @override
  Future<Result<UserModel>> verifyOtp({
    required String mobile,
    required String otp,
  }) async {
    if (!await _networkInfo.isConnected) {
      return const ErrorResult(
        NetworkFailure(
          message: 'No internet connection. Please check your network.',
        ),
      );
    }

    try {
      final authResponse = await _remoteDataSource.login(
        LoginRequestModel(mobile: mobile, otp: otp),
      );
      await _localDataSource.saveToken(authResponse.accessToken);
      await _localDataSource.saveUser(authResponse.user);
      return Success(authResponse.user);
    } on AppException catch (e) {
      return ErrorResult(Failure.fromException(e));
    }
  }

  @override
  Future<Result<UserModel?>> checkAuthStatus() async {
    try {
      final token = await _localDataSource.getAccessToken();
      if (token == null || token.isEmpty) {
        return const Success(null);
      }

      final cached = _localDataSource.getCachedUser();
      if (AppConfig.useMockData && cached != null) {
        return Success(cached);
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
