import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jaiswal_club/app.dart';
import 'package:jaiswal_club/core/constants/app_constants.dart';
import 'package:jaiswal_club/core/di/injection_container.dart';

import 'support/test_app.dart';

void main() {
  /// A signed-in member on a small phone, on the Directory screen.
  Future<void> openDirectory(WidgetTester tester) async {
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
    GoRouter.of(tester.element(find.byType(NavigationBar))).push('/directory');
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('a city shows its teams and each profile', (tester) async {
    await openDirectory(tester);
    await tap(tester, find.text('Surat'));
    expect(find.text('Leaders'), findsOneWidget);
    expect(find.text('Events & Finance'), findsOneWidget);

    await tap(tester, find.text('Ramesh Jaiswal'));
    expect(find.text('+91 90000 00001'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('WhatsApp'),
      100,
      scrollable: find.byType(Scrollable).last,
    );

    // Without a number from the server there is nothing to call.
    await tap(tester, find.byType(BackButton));
    await tap(tester, find.text('Asha Jaiswal'));
    expect(find.text('Call'), findsNothing);
    expect(find.text('WhatsApp'), findsNothing);
  });

  testWidgets('the first screen searches cities only', (tester) async {
    await openDirectory(tester);
    await tester.enterText(find.byType(TextField), 'sur');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text('Surat'), findsOneWidget);
    expect(find.text('Ahmedabad'), findsNothing);

    await tap(tester, find.byTooltip('Clear'));
    expect(find.text('Ahmedabad'), findsOneWidget);
  });

  // The National card is hidden for now.
  // testWidgets('national office bearers have their own card', (tester) async {
  // await openDirectory(tester);
  // await tap(tester, find.text('National'));
  // expect(find.text('Mohan'), findsOneWidget);
  // });

  testWidgets('search matches name, city or post', (tester) async {
    await openDirectory(tester);
    await tap(tester, find.byTooltip('Search office bearers'));
    // Everyone is listed before anything is typed.
    expect(find.text('Asha Jaiswal'), findsOneWidget);
    expect(find.text('Ramesh Jaiswal'), findsOneWidget);

    Future<void> type(String words) async {
      await tester.enterText(find.byType(TextField), words);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();
    }

    await type('asha');
    expect(find.text('Asha Jaiswal'), findsOneWidget);
    expect(find.text('Ramesh Jaiswal'), findsNothing);

    await type('president');
    expect(find.text('Ramesh Jaiswal'), findsOneWidget);
    await type('zzz');
    expect(find.text('Nothing found.'), findsOneWidget);
  });
}
