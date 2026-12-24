import 'package:equatable/equatable.dart';

/// Request payload for user sign-in.
class LoginRequestModel extends Equatable {
  const LoginRequestModel({required this.email, required this.password});

  final String email;
  final String password;

  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password};
  }

  @override
  List<Object?> get props => [email, password];
}
