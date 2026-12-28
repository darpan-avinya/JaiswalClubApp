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
import 'package:jaiswal_club/features/membership/repository/membership_data_source.dart';

import 'support/test_app.dart';

void main() {
  Future<GoRouter> signIn(
    WidgetTester tester, {
    String language = 'en',
    bool connected = true,
  }) async {
    // As narrow as a small phone, so overflows show up; tall enough to see all.
    tester.view.physicalSize = const Size(360, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({'locale': language});
    FlutterSecureStorage.setMockInitialValues({});
    PackageInfo.setMockInitialValues(
      appName: 'Jaiswal Club',
      packageName: 'test',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
    await initTestDependencies();
    addTearDown(sl.reset);
    if (!connected) {
      await sl.unregister<MembershipDataSource>();
      sl.registerLazySingleton<MembershipDataSource>(
        UnconnectedMembershipDataSource.new,
      );
    }
    await tester.pumpWidget(const JaiswalClubApp());
    await tester.pump(AppConstants.splashMinDuration);
    await tester.pumpAndSettle();
    final router = GoRouter.of(tester.element(find.byType(NavigationBar)));
    router.push(RouteNames.login);
    await tester.pumpAndSettle();
    for (final text in ['9000000000', '1234']) {
      await tester.enterText(find.byType(TextFormField), text);
      await tester.pump();
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
    }
    return router;
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  for (final language in ['en', 'gu', 'hi']) {
    testWidgets(
      'choose the plan, send the payment, see it waiting ($language)',
      (tester) async {
        final router = await signIn(tester, language: language);
        router.push(RouteNames.membershipPlans);
        await tester.pumpAndSettle();
        expect(find.textContaining('1,100'), findsOneWidget);
        await tap(tester, find.byType(FilledButton));

        // Nothing is sent without the transaction number.
        final submit = find.byType(FilledButton);
        await tester.scrollUntilVisible(
          submit,
          200,
          scrollable: find.byType(Scrollable).last,
        );
        await tap(tester, submit);
        expect(find.byType(TextFormField), findsOneWidget);
        await tester.ensureVisible(find.byType(TextFormField));
        await tester.enterText(find.byType(TextFormField), 'TXN123');
        await tap(tester, submit);

        await tester.scrollUntilVisible(
          find.text('TXN123'),
          200,
          scrollable: find.byType(Scrollable).last,
        );
        await tap(tester, find.byType(FilledButton));
        await tester.scrollUntilVisible(
          find.text('TXN123'),
          200,
          scrollable: find.byType(Scrollable).last,
        );
      },
    );
  }

  testWidgets('says so while the API is not connected', (tester) async {
    final router = await signIn(tester, connected: false);
    router.push(RouteNames.membershipStatus);
    await tester.pumpAndSettle();
    expect(
      find.text('Membership details are not available yet.'),
      findsOneWidget,
    );
  });
}
