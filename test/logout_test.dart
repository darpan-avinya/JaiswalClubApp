import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:jaiswal_club/core/di/injection_container.dart';
import 'package:jaiswal_club/features/auth/bloc/auth_bloc.dart';
import 'package:jaiswal_club/features/auth/bloc/auth_event.dart';
import 'package:jaiswal_club/features/auth/bloc/auth_state.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_auth.dart';
import 'support/test_app.dart';

class _SlowLogout extends AuthMockDataSource {
  final answer = Completer<void>();

  @override
  Future<void> logout() => answer.future;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'logout does not leave the app loading while the server answers',
    () async {
      SharedPreferences.setMockInitialValues({});
      FlutterSecureStorage.setMockInitialValues({'access_token': 't'});
      PackageInfo.setMockInitialValues(
        appName: 'Jaiswal Club',
        packageName: 'test',
        version: '1.0.0',
        buildNumber: '1',
        buildSignature: '',
      );
      final server = _SlowLogout();
      await initTestDependencies(auth: server);
      addTearDown(sl.reset);
      final bloc = sl<AuthBloc>();

      bloc.add(const AuthLogoutRequested());
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state, const AuthUnauthenticated());

      // A new OTP waits for the old session to be cleared first.
      bloc.add(const AuthOtpRequested('9999999999'));
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state, const AuthLoading());
      server.answer.complete();
      await expectLater(bloc.stream, emits(isA<AuthOtpSent>()));
      expect(
        await const FlutterSecureStorage().read(key: 'access_token'),
        isNull,
      );
    },
  );
}
