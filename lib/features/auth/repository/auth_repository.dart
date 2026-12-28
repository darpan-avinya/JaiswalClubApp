import '../../../core/error/result.dart';
import '../../profile/models/profile_form_data.dart';
import '../models/otp_info.dart';
import '../models/user_model.dart';

/// Contract for authentication operations.
abstract class AuthRepository {
  Future<Result<OtpInfo>> sendOtp(String mobile);

  /// The signed-in user, or `null` when the number is new and has to register.
  Future<Result<UserModel?>> verifyOtp({
    required String mobile,
    required String otp,
    String purpose = OtpInfo.login,
  });

  /// Creates the account and signs in.
  Future<Result<UserModel>> register({
    required String mobile,
    required ProfileFormData data,
  });

  Future<Result<UserModel?>> checkAuthStatus();

  Future<Result<void>> setLanguage(String code);

  Future<Result<void>> logout();

  /// The saved session is removed only when the server has deleted.
  Future<Result<void>> deleteAccount();
}
