import 'package:equatable/equatable.dart';

import 'user_model.dart';

/// Response payload returned after the OTP is verified.
class AuthResponseModel extends Equatable {
  const AuthResponseModel({
    required this.accessToken,
    required this.user,
    this.refreshToken,
  });

  final String accessToken;

  /// Gets the next access token; see `SessionRenewer`.
  final String? refreshToken;
  final UserModel user;

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    final token = json['token'];
    final user = json['user'];
    if (token is! String || user is! Map<String, dynamic>) {
      throw const FormatException('Missing token or user in response.');
    }
    return AuthResponseModel(
      accessToken: token,
      refreshToken: json['refreshToken'] as String?,
      user: UserModel.fromJson(user),
    );
  }

  @override
  List<Object?> get props => [accessToken, refreshToken, user];
}
