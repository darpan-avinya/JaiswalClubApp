import '../../../core/error/result.dart';
import '../models/user_model.dart';

/// Contract for authentication operations.
abstract class AuthRepository {
  Future<Result<UserModel>> login({
    required String email,
    required String password,
  });

  Future<Result<UserModel?>> checkAuthStatus();

  Future<Result<void>> logout();
}
