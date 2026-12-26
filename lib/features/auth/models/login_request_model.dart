import 'package:equatable/equatable.dart';

/// Request payload for verifying the OTP sent to a mobile number.
class LoginRequestModel extends Equatable {
  const LoginRequestModel({
    required this.mobile,
    required this.otp,
    this.purpose = 'login',
  });

  final String mobile;
  final String otp;
  final String purpose;

  Map<String, dynamic> toJson() {
    return {'phone': mobile, 'otp': otp, 'purpose': purpose};
  }

  @override
  List<Object?> get props => [mobile, otp, purpose];
}
