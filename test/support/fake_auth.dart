import 'package:jaiswal_club/core/error/exceptions.dart';
import 'package:jaiswal_club/features/profile/models/profile_form_data.dart';

import 'fake_profile.dart';

import 'package:jaiswal_club/features/auth/models/auth_response_model.dart';
import 'package:jaiswal_club/features/auth/models/login_request_model.dart';
import 'package:jaiswal_club/features/auth/models/otp_info.dart';
import 'package:jaiswal_club/features/auth/models/user_model.dart';
import 'package:jaiswal_club/features/auth/repository/auth_remote_data_source.dart';

/// Sample users for development. The OTP is always [otp]. Mobile number
/// [officerMobile] signs in as an office bearer, [nonMemberMobile] as a paid
/// non-member, [newMobile] has to register, any other number is an ordinary
/// member.
class AuthMockDataSource implements AuthRemoteDataSource {
  static const otp = '1234';
  static const officerMobile = '9999999999';
  static const nonMemberMobile = '8888888888';
  static const newMobile = '7777777777';

  UserModel _user = _userFor('9000000000');

  static UserModel _userFor(String mobile) => UserModel(
    id: '1',
    name: 'Sample Member',
    mobile: mobile,
    type: mobile == nonMemberMobile ? UserType.nonMember : UserType.member,
    role: mobile == officerMobile ? 'President' : null,
    permissions: mobile == officerMobile ? const ['Reports.View'] : const [],
    status: 'active',
    email: 'member@example.com',
    profile: ProfileMockDataSource.profileFrom(
      ProfileFormData(
        firstName: 'Sample',
        lastName: 'Member',
        dateOfBirth: DateTime(1995, 8, 20),
        gender: 'male',
        stateId: 7,
        cityId: 2,
        wingId: 2,
        address: '12, Station Road',
        educationId: 1,
        professionId: 1,
      ),
    ),
  );

  @override
  Future<OtpInfo> sendOtp(String mobile) async =>
      OtpInfo(purpose: mobile == newMobile ? OtpInfo.register : OtpInfo.login);

  @override
  Future<AuthResponseModel?> verifyOtp(LoginRequestModel request) async {
    if (request.otp != otp) {
      throw const ValidationException(
        message: '',
        statusCode: 401,
        code: 'OTP_INVALID',
      );
    }
    if (request.purpose == OtpInfo.register) return null;
    _user = _userFor(request.mobile);
    return AuthResponseModel(accessToken: 'mock-token', user: _user);
  }

  @override
  Future<AuthResponseModel> register(
    String mobile,
    ProfileFormData data,
  ) async {
    _user = UserModel(
      id: '2',
      name: '${data.firstName} ${data.lastName}',
      mobile: mobile,
      status: 'pending',
      email: data.email,
      profile: ProfileMockDataSource.profileFrom(data),
    );
    return AuthResponseModel(accessToken: 'mock-token', user: _user);
  }

  @override
  Future<UserModel> getProfile() async => _user;

  @override
  Future<void> setLanguage(String code) async {}

  @override
  Future<void> logout() async {}

  bool deleted = false;

  @override
  Future<void> deleteAccount() async => deleted = true;
}
