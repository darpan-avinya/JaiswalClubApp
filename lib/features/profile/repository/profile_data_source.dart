import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../core/error/exceptions.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../../auth/models/user_model.dart';
import '../models/lookup_item.dart';
import '../models/profile_form_data.dart';

abstract class ProfileDataSource {
  Future<List<LookupItem>> states();
  Future<List<LookupItem>> cities(int stateId);
  Future<List<LookupItem>> educations();
  Future<List<LookupItem>> professions();
  Future<List<LookupItem>> wings();
  Future<UserModel> saveProfile(ProfileFormData data);
  Future<UserModel> uploadPhoto(String path);
  Future<Uint8List> photo(String path);
}

class ProfileRemoteDataSource implements ProfileDataSource {
  const ProfileRemoteDataSource(this._client);

  final DioClient _client;

  Future<List<LookupItem>> _list(String path, [Map<String, dynamic>? q]) async {
    final response = await _client.get<List<dynamic>>(path, queryParameters: q);
    return [
      for (final item in response.data ?? const [])
        LookupItem.fromJson(item as Map<String, dynamic>),
    ];
  }

  @override
  Future<List<LookupItem>> states() => _list(ApiEndpoints.states);

  @override
  Future<List<LookupItem>> cities(int stateId) =>
      _list(ApiEndpoints.cities, {'stateId': stateId});

  @override
  Future<List<LookupItem>> educations() => _list(ApiEndpoints.educations);

  @override
  Future<List<LookupItem>> professions() => _list(ApiEndpoints.professions);

  @override
  Future<List<LookupItem>> wings() => _list(ApiEndpoints.wings);

  @override
  Future<UserModel> saveProfile(ProfileFormData data) async {
    final response = await _client.put<Map<String, dynamic>>(
      ApiEndpoints.myProfile,
      data: data.toJson(),
    );
    return _user(response.data);
  }

  @override
  Future<UserModel> uploadPhoto(String path) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiEndpoints.myPhoto,
      data: FormData.fromMap({'file': await MultipartFile.fromFile(path)}),
    );
    return _user(response.data);
  }

  @override
  Future<Uint8List> photo(String path) async {
    final response = await _client.get<List<int>>(
      path,
      options: Options(responseType: ResponseType.bytes),
    );
    return Uint8List.fromList(response.data ?? const []);
  }

  UserModel _user(Map<String, dynamic>? json) {
    if (json == null) throw const ServerException(message: 'Empty response.');
    return UserModel.fromJson(json);
  }
}
