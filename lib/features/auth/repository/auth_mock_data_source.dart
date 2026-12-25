import '../../../core/error/exceptions.dart';
import '../models/auth_response_model.dart';
import '../models/login_request_model.dart';
import '../models/user_model.dart';
import 'auth_remote_data_source.dart';

/// Sample users for development. The OTP is always [otp]. Mobile number
/// [officerMobile] signs in as an office bearer, [nonMemberMobile] as a paid
/// non-member, any other number as an ordinary member.
class AuthMockDataSource implements AuthRemoteDataSource {
  static const otp = '1234';
  static const officerMobile = '9999999999';
  static const nonMemberMobile = '8888888888';

  UserModel _user = _userFor('9000000000');

  static UserModel _userFor(String mobile) => UserModel(
    id: '1',
    name: 'Sample Member',
    mobile: mobile,
    type: mobile == nonMemberMobile ? UserType.nonMember : UserType.member,
    role: mobile == officerMobile ? 'President' : null,
    permissions: mobile == officerMobile ? const ['reports.view'] : const [],
  );

  @override
  Future<void> sendOtp(String mobile) async {}

  @override
  Future<AuthResponseModel> login(LoginRequestModel request) async {
    if (request.otp != otp) {
      throw const ValidationException(message: '', statusCode: null);
    }
    _user = _userFor(request.mobile);
    return AuthResponseModel(accessToken: 'mock-token', user: _user);
  }

  @override
  Future<UserModel> getProfile() async => _user;

  @override
  Future<void> logout() async {}
}
