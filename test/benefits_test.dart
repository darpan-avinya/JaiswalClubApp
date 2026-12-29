import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jaiswal_club/app.dart';
import 'package:jaiswal_club/core/constants/app_constants.dart';
import 'package:jaiswal_club/core/di/injection_container.dart';
import 'package:jaiswal_club/features/benefits/repository/benefits_data_source.dart';

import 'support/fake_benefits.dart';
import 'support/test_app.dart';

void main() {
  /// A signed-in member on a small phone.
  Future<void> openBenefits(WidgetTester tester, {bool empty = false}) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({'locale': 'en'});
    FlutterSecureStorage.setMockInitialValues({});
    PackageInfo.setMockInitialValues(
      appName: 'Jaiswal Club',
      packageName: 'test',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
    await initTestDependencies();
    if (empty) {
      await sl.unregister<BenefitsDataSource>();
      sl.registerLazySingleton<BenefitsDataSource>(NoBenefitsDataSource.new);
    }
    addTearDown(sl.reset);
    await tester.pumpWidget(const JaiswalClubApp());
    await tester.pump(AppConstants.splashMinDuration);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    for (final text in ['9000000000', '1234']) {
      await tester.enterText(find.byType(TextFormField), text);
      await tester.pump();
      await tester.ensureVisible(find.byType(FilledButton));
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
    }
    GoRouter.of(tester.element(find.byType(NavigationBar))).push('/benefits');
    await tester.pumpAndSettle();
  }

  testWidgets('a benefit opens with its details', (tester) async {
    await openBenefits(tester);
    await tester.tap(find.text('Health check-up offer'));
    await tester.pumpAndSettle();

    expect(find.text('Benefit Detail'), findsOneWidget);
    expect(find.text('20%'), findsOneWidget);
    expect(find.text('31 Mar 2027'), findsOneWidget);
    expect(find.text('Surat, Gujarat'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Call'),
      100,
      scrollable: find.byType(Scrollable).last,
    );
  });

  testWidgets('says so when there are no benefits', (tester) async {
    await openBenefits(tester, empty: true);
    expect(find.text('No benefits yet.'), findsOneWidget);
  });
}
