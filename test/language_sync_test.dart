import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jaiswal_club/app.dart';
import 'package:jaiswal_club/core/constants/app_constants.dart';
import 'package:jaiswal_club/core/di/injection_container.dart';
import 'package:jaiswal_club/core/localization/locale_cubit.dart';
import 'package:jaiswal_club/features/auth/bloc/auth_bloc.dart';
import 'package:jaiswal_club/features/auth/bloc/auth_event.dart';

import 'support/fake_auth.dart';
import 'support/test_app.dart';

class _Server extends AuthMockDataSource {
  final languages = <String>[];

  @override
  Future<void> setLanguage(String code) async => languages.add(code);
}

void main() {
  testWidgets('the server learns the language of a signed-in user only', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'locale': 'gu'});
    FlutterSecureStorage.setMockInitialValues({});
    PackageInfo.setMockInitialValues(
      appName: 'Jaiswal Club',
      packageName: 'test',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
    final server = _Server();
    await initTestDependencies(auth: server);
    addTearDown(sl.reset);

    await tester.pumpWidget(const JaiswalClubApp());
    await tester.pump(AppConstants.splashMinDuration);
    await tester.pumpAndSettle();

    // A guest has no account to save it on.
    await sl<LocaleCubit>().select('hi');
    await tester.pumpAndSettle();
    expect(server.languages, isEmpty);

    sl<AuthBloc>().add(
      const AuthOtpSubmitted(mobile: '9000000000', otp: '1234'),
    );
    await tester.pumpAndSettle();
    expect(server.languages, ['hi']);

    await sl<LocaleCubit>().select('en');
    await tester.pumpAndSettle();
    expect(server.languages, ['hi', 'en']);
  });
}
