import '../../../core/error/exceptions.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../models/auth_response_model.dart';
import '../models/login_request_model.dart';
import '../models/user_model.dart';

/// Remote data source for authentication API calls.
abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login(LoginRequestModel request);
  Future<UserModel> getProfile();
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._dioClient);

  final DioClient _dioClient;

  @override
  Future<AuthResponseModel> login(LoginRequestModel request) async {
    final response = await _dioClient.post<Map<String, dynamic>>(
      ApiEndpoints.login,
      data: request.toJson(),
    );
    final data = response.data;
    if (data == null) {
      throw const ServerException(message: 'Empty response from login API.');
    }
    try {
      return AuthResponseModel.fromJson(data);
    } on FormatException catch (e) {
      throw ValidationException(message: e.message);
    }
  }

  @override
  Future<UserModel> getProfile() async {
    final response = await _dioClient.get<Map<String, dynamic>>(
      ApiEndpoints.profile,
    );
    final data = response.data;
    if (data == null) {
      throw const ServerException(message: 'Empty response from profile API.');
    }
    return UserModel.fromJson(data);
  }

  @override
  Future<void> logout() async {
    await _dioClient.post<void>(ApiEndpoints.logout);
  }
}
