import 'package:equatable/equatable.dart';

import '../../../core/constants/app_constants.dart';

/// The server's answer to "send OTP".
class OtpInfo extends Equatable {
  const OtpInfo({
    this.purpose = login,
    this.resendAfterSeconds = AppConstants.otpResendSeconds,
    this.emailMasked,
  });

  static const login = 'login';
  static const register = 'register';

  /// [login] for a registered number, [register] for a new one. The same value
  /// goes back with the OTP.
  final String purpose;
  final int resendAfterSeconds;

  /// Set when the code was also sent to the account's email.
  final String? emailMasked;

  factory OtpInfo.fromJson(Map<String, dynamic> json) => OtpInfo(
    purpose: json['purpose'] as String? ?? login,
    resendAfterSeconds:
        (json['resendAfterSeconds'] as num?)?.toInt() ??
        AppConstants.otpResendSeconds,
    emailMasked: json['emailMasked'] as String?,
  );

  @override
  List<Object?> get props => [purpose, resendAfterSeconds, emailMasked];
}
