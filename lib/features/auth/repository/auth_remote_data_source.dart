import '../../../core/error/exceptions.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/storage/secure_storage_service.dart';
import '../models/auth_response_model.dart';
import '../models/login_request_model.dart';
import '../models/user_model.dart';

/// Remote data source for authentication API calls.
abstract class AuthRemoteDataSource {
  Future<void> sendOtp(String mobile);
  Future<AuthResponseModel> login(LoginRequestModel request);
  Future<UserModel> getProfile();
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._dioClient, this._secureStorage);

  final DioClient _dioClient;
  final SecureStorageService _secureStorage;

  /// Always by OTP, on known devices too. New users register in Module 3.
  @override
  Future<void> sendOtp(String mobile) async {
    try {
      await _dioClient.post<void>(
        ApiEndpoints.sendOtp,
        data: {'phone': mobile, 'purpose': 'login'},
      );
    } on ServerException catch (e) {
      if (e.statusCode != 404) rethrow;
      throw const ServerException(
        message: '',
        statusCode: 404,
        code: 'NOT_REGISTERED',
      );
    }
  }

  @override
  Future<AuthResponseModel> login(LoginRequestModel request) async {
    final response = await _dioClient.post<Map<String, dynamic>>(
      ApiEndpoints.verifyOtp,
      data: {
        ...request.toJson(),
        'deviceId': await _secureStorage.getDeviceId(),
      },
    );
    try {
      return AuthResponseModel.fromJson(response.data ?? const {});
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
  Future<void> logout() async {
    await _dioClient.post<void>(ApiEndpoints.logout);
  }
}
