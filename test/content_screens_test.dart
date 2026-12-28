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
import 'package:jaiswal_club/features/content/repository/content_data_source.dart';

import 'support/fake_content.dart';
import 'support/test_app.dart';

void main() {
  Future<GoRouter> start(WidgetTester tester, {bool connected = true}) async {
    // A small phone, so overflows show up.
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
    if (!connected) {
      await sl.unregister<ContentDataSource>();
      sl.registerLazySingleton<ContentDataSource>(EmptyContentDataSource.new);
    }
    await tester.pumpWidget(const JaiswalClubApp());
    await tester.pump(AppConstants.splashMinDuration);
    await tester.pumpAndSettle();
    return GoRouter.of(tester.element(find.byType(NavigationBar)));
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder.first);
    await tester.pumpAndSettle();
  }

  testWidgets('notices open their detail; albums open photos', (tester) async {
    await start(tester);

    await tap(tester, find.text('Notices'));
    await tap(tester, find.text('Annual General Meeting'));
    expect(find.text('Notice Detail'), findsOneWidget);
    expect(find.text('05 Jan 2027'), findsOneWidget);
    expect(find.textContaining('All members are invited'), findsOneWidget);
    await tap(tester, find.byType(BackButton));

    await tap(tester, find.text('Gallery'));
    expect(find.text('120 photos'), findsOneWidget);
    await tap(tester, find.text('Diwali Milan'));
    await tap(tester, find.byIcon(Icons.image_outlined));
    expect(find.text('1 / 12'), findsOneWidget);
    await tester.fling(find.byType(PageView), const Offset(-300, 0), 1000);
    await tester.pumpAndSettle();
    expect(find.text('2 / 12'), findsOneWidget);
    await tap(tester, find.byType(CloseButton));
  });

  testWidgets('trustee, office bearers, videos and contact', (tester) async {
    final router = await start(tester);
    Future<void> open(String path) async {
      router.push(path);
      await tester.pumpAndSettle();
    }

    await open('/trustee');
    expect(find.text('Managing Trustee'), findsOneWidget);
    router.pop();

    await open('/office-bearers');
    // Guests never see the number.
    expect(find.textContaining('Login for phone'), findsWidgets);
    expect(find.textContaining('90000'), findsNothing);
    await tap(tester, find.widgetWithText(ChoiceChip, 'National'));
    expect(find.textContaining('President'), findsOneWidget);
    expect(find.textContaining('Secretary'), findsNothing);
    router.pop();

    await open('/videos');
    await tap(tester, find.text('Trustee address'));
    expect(find.text('Could not open this.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    router.pop();

    await open('/contact');
    await tester.scrollUntilVisible(
      find.text('Anant Jaiswal'),
      200,
      scrollable: find.byType(Scrollable).last,
    );

    // On a tall screen the credit still sits at the very bottom.
    tester.view.physicalSize = const Size(360, 1200);
    await tester.pumpAndSettle();
    expect(
      tester.getBottomLeft(find.text(AppConstants.developerWebsite)).dy,
      greaterThan(1150),
    );
  });

  testWidgets('a member opens the same screens from the menu', (tester) async {
    final router = await start(tester);
    router.push(RouteNames.login);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '9000000000');
    await tester.pump();
    await tap(tester, find.byType(FilledButton));
    await tester.enterText(find.byType(TextFormField), '1234');
    await tester.pump();
    await tap(tester, find.byType(FilledButton));
    await tap(tester, find.text('Menu'));

    for (final (link, shown) in [
      ('Notices', 'Annual General Meeting'),
      ('Gallery', 'Diwali Milan'),
      ('Trustee Message', 'Managing Trustee'),
      ('Office Bearers', '+91 90000 00000'),
      ('Videos', 'Trustee address'),
      ('Contact Us', 'office@example.com'),
    ]) {
      await tester.scrollUntilVisible(
        find.widgetWithText(ListTile, link),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tap(tester, find.widgetWithText(ListTile, link));
      expect(find.textContaining(shown), findsWidgets, reason: link);
      await tap(tester, find.byType(BackButton));
    }
  });

  testWidgets('every screen says so when the server has nothing', (
    tester,
  ) async {
    final router = await start(tester, connected: false);
    for (final (path, message) in [
      ('/notices/detail', 'No notices yet.'),
      ('/trustee', 'No message yet.'),
      ('/office-bearers', 'No office bearers to show yet.'),
      ('/videos', 'No videos yet.'),
      ('/contact', 'Contact details are not available yet.'),
    ]) {
      router.push(path);
      await tester.pumpAndSettle();
      expect(find.text(message), findsOneWidget, reason: path);
      router.pop();
      await tester.pumpAndSettle();
    }
    await tap(tester, find.text('Gallery'));
    expect(find.text('No albums yet.'), findsOneWidget);
  });
}
