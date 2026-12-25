import '../../../core/error/result.dart';
import '../models/user_model.dart';

/// Contract for authentication operations.
abstract class AuthRepository {
  Future<Result<void>> sendOtp(String mobile);

  Future<Result<UserModel>> verifyOtp({
    required String mobile,
    required String otp,
  });

  Future<Result<UserModel?>> checkAuthStatus();

  Future<Result<void>> logout();
}
