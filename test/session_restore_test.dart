import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jaiswal_club/core/di/injection_container.dart';
import 'package:jaiswal_club/core/error/result.dart';
import 'package:jaiswal_club/features/auth/models/user_model.dart';
import 'package:jaiswal_club/features/auth/repository/auth_repository.dart';

import 'support/fake_auth.dart';
import 'support/test_app.dart';

void main() {
  test('a signed-in user is still signed in after an app restart', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    PackageInfo.setMockInitialValues(
      appName: 'Jaiswal Club',
      packageName: 'test',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );

    final server = AuthMockDataSource();
    await initTestDependencies(auth: server);
    await sl<AuthRepository>().verifyOtp(mobile: '9999999999', otp: '1234');

    // A restart builds everything again; only the storage survives.
    await sl.reset();
    await initTestDependencies(auth: server);
    addTearDown(sl.reset);
    final result = await sl<AuthRepository>().checkAuthStatus();

    final user = (result as Success<UserModel?>).data;
    expect(user?.mobile, '9999999999');
    expect(user?.permissions, ['reports.view']);
    expect(user?.type, UserType.member);
  });
}
