import '../../../core/error/exceptions.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/storage/secure_storage_service.dart';
import '../models/auth_response_model.dart';
import '../../profile/models/profile_form_data.dart';
import '../models/login_request_model.dart';
import '../models/otp_info.dart';
import '../models/user_model.dart';

/// Remote data source for authentication API calls.
abstract class AuthRemoteDataSource {
  Future<OtpInfo> sendOtp(String mobile);

  /// The signed-in user, or `null` when a new number has been verified and the
  /// user has to register.
  Future<AuthResponseModel?> verifyOtp(LoginRequestModel request);
  Future<AuthResponseModel> register(String mobile, ProfileFormData data);
  Future<UserModel> getProfile();

  /// The server writes notifications in this language: `en`, `hi` or `gu`.
  Future<void> setLanguage(String code);
  Future<void> logout();

  /// Erases the account and signs out every phone.
  Future<void> deleteAccount();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._dioClient, this._secureStorage);

  final DioClient _dioClient;
  final SecureStorageService _secureStorage;

  /// Always by OTP, on known devices too. Without a purpose the server answers
  /// `login` or `register`, depending on the number.
  @override
  Future<OtpInfo> sendOtp(String mobile) async {
    final response = await _dioClient.post<Map<String, dynamic>>(
      ApiEndpoints.sendOtp,
      data: {'phone': mobile},
    );
    return OtpInfo.fromJson(response.data ?? const {});
  }

  @override
  Future<AuthResponseModel?> verifyOtp(LoginRequestModel request) async {
    final response = await _dioClient.post<Map<String, dynamic>>(
      ApiEndpoints.verifyOtp,
      data: {
        ...request.toJson(),
        'deviceId': await _secureStorage.getDeviceId(),
      },
    );
    if (request.purpose == OtpInfo.register) return null;
    return _session(response.data);
  }

  @override
  Future<AuthResponseModel> register(
    String mobile,
    ProfileFormData data,
  ) async {
    final response = await _dioClient.post<Map<String, dynamic>>(
      ApiEndpoints.register,
      data: {
        ...data.toJson(),
        'phone': mobile,
        'deviceId': await _secureStorage.getDeviceId(),
        'userType': 'member',
      },
    );
    return _session(response.data);
  }

  AuthResponseModel _session(Map<String, dynamic>? json) {
    try {
      return AuthResponseModel.fromJson(json ?? const {});
    } on FormatException catch (e) {
      throw ServerException(message: e.message);
    }
  }

  @override
  Future<UserModel> getProfile() async {
    final response = await _dioClient.get<Map<String, dynamic>>(
      ApiEndpoints.whoAmI,
    );
    final data = response.data;
    if (data == null) {
      throw const ServerException(message: 'Empty response from whoami.');
    }
    return UserModel.fromJson(data);
  }

  @override
  Future<void> setLanguage(String code) async {
    await _dioClient.put<void>(ApiEndpoints.language, data: {'language': code});
  }

  @override
  Future<void> logout() async {
    await _dioClient.post<void>(ApiEndpoints.logout);
  }

  @override
  Future<void> deleteAccount() async {
    await _dioClient.post<void>(ApiEndpoints.deleteAccount);
  }
}
