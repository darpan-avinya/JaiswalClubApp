import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jaiswal_club/app.dart';
import 'package:jaiswal_club/core/constants/app_constants.dart';
import 'package:jaiswal_club/core/di/injection_container.dart';
import 'package:jaiswal_club/core/router/route_names.dart';

import 'support/fake_auth.dart';
import 'support/test_app.dart';

void main() {
  testWidgets('the account goes only after the right OTP and a confirmation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({'locale': 'gu'});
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
    addTearDown(sl.reset);

    Future<void> tap(Finder finder) async {
      await tester.ensureVisible(finder);
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    Future<void> type(String text) async {
      await tester.enterText(find.byType(TextFormField), text);
      await tester.pump();
    }

    await tester.pumpWidget(const JaiswalClubApp());
    await tester.pump(AppConstants.splashMinDuration);
    await tester.pumpAndSettle();
    final router = GoRouter.of(tester.element(find.byType(NavigationBar)));

    router.push(RouteNames.login);
    await tester.pumpAndSettle();
    // The developer's name follows the chosen language.
    expect(find.textContaining('અનંત જાયસ્વાલ'), findsOneWidget);
    await type('9000000000');
    await tap(find.byType(FilledButton));
    await type('1234');
    await tap(find.byType(FilledButton));

    router.push('/settings/delete-account');
    await tester.pumpAndSettle();
    await tap(find.byType(FilledButton));

    final delete = find.widgetWithText(FilledButton, 'કાઢી નાખો');
    Future<void> confirm() async {
      await tap(delete);
      await tap(delete.last);
    }

    await type('0000');
    await confirm();
    expect(server.deleted, isFalse);
    await tester.pump(const Duration(seconds: 5));

    await type('1234');
    await confirm();
    expect(server.deleted, isTrue);
    expect(find.text('તમારું એકાઉન્ટ કાઢી નાખ્યું છે.'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(
      await const FlutterSecureStorage().read(key: AppConstants.accessTokenKey),
      isNull,
    );
    await tester.pump(const Duration(minutes: 2));
  });
}
