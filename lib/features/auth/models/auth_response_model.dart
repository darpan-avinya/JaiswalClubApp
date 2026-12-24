import 'package:equatable/equatable.dart';

import 'user_model.dart';

/// Response payload returned by the authentication endpoint.
class AuthResponseModel extends Equatable {
  const AuthResponseModel({
    required this.accessToken,
    this.refreshToken,
    required this.user,
  });

  final String accessToken;
  final String? refreshToken;
  final UserModel user;

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    final userJson = json['user'];
    if (userJson is! Map<String, dynamic>) {
      throw const FormatException(
        'Missing or invalid user object in response.',
      );
    }
    return AuthResponseModel(
      accessToken: (json['access_token'] ?? json['token'] ?? '') as String,
      refreshToken: json['refresh_token'] as String?,
      user: UserModel.fromJson(userJson),
    );
  }

  @override
  List<Object?> get props => [accessToken, refreshToken, user];
}
