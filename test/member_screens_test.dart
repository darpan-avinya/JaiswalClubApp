import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jaiswal_club/app.dart';
import 'package:jaiswal_club/core/constants/app_constants.dart';
import 'package:jaiswal_club/core/di/injection_container.dart';
import 'package:jaiswal_club/features/auth/bloc/auth_bloc.dart';
import 'package:jaiswal_club/features/auth/bloc/auth_state.dart';

import 'support/fake_auth.dart';
import 'support/test_app.dart';

void main() {
  /// Signs [mobile] in on a phone tall enough to show a whole screen.
  Future<void> signIn(WidgetTester tester, String mobile) async {
    tester.view.physicalSize = const Size(360, 2000);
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
    await tester.enterText(find.byType(TextFormField), mobile);
    await tester.pump();
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '1234');
    await tester.pump();
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('member home shows the shortcuts and this week', (tester) async {
    await signIn(tester, '9000000000');

    for (final tile in ['Directory', 'Donation', 'Benefits']) {
      expect(find.text(tile), findsOneWidget, reason: tile);
    }
    // Only for office bearers.
    expect(find.text('Reports'), findsNothing);
    expect(find.text('This Week'), findsOneWidget);
    await tap(tester, find.text('View all').first);
    expect(find.byType(BackButton), findsOneWidget);
  });

  testWidgets('an office bearer also gets Reports', (tester) async {
    await signIn(tester, AuthMockDataSource.officerMobile);
    expect(find.text('Reports'), findsOneWidget);
    await tap(tester, find.text('Menu'));
    expect(find.text('Reports'), findsOneWidget);
  });

  testWidgets('a paid non-member sees only what they may open', (tester) async {
    await signIn(tester, AuthMockDataSource.nonMemberMobile);

    final bar = find.byType(NavigationBar);
    expect(tester.widget<NavigationBar>(bar).destinations, hasLength(2));
    await tap(tester, find.text('Menu'));
    expect(tester.widget<NavigationBar>(bar).selectedIndex, 1);
    // The tab bar has some of the same words, so only the menu is searched.
    Finder inMenu(String entry) => find.descendant(
      of: find.byType(SingleChildScrollView),
      matching: find.text(entry),
    );
    for (final entry in ['Matrimony', 'Notices', 'Membership', 'Settings']) {
      expect(inMenu(entry), findsOneWidget);
    }
    for (final entry in ['Directory', 'Events', 'Donation', 'Feedback']) {
      expect(inMenu(entry), findsNothing);
    }
  });

  testWidgets('settings hides the phone, changes language and logs out', (
    tester,
  ) async {
    await signIn(tester, '9000000000');
    await tap(tester, find.text('Menu'));
    await tap(tester, find.text('Settings'));

    final hide = find.widgetWithText(SwitchListTile, 'Hide my phone number');
    expect(tester.widget<SwitchListTile>(hide).value, isFalse);
    await tap(tester, hide);
    expect(tester.widget<SwitchListTile>(hide).value, isTrue);
    // Saving the one value must not clear the rest of the profile.
    final user = (sl<AuthBloc>().state as AuthAuthenticated).user;
    expect(user.email, 'member@example.com');
    expect(user.profile?.address, '12, Station Road');
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await tap(tester, find.widgetWithText(ChoiceChip, 'हिन्दी'));
    expect(find.text('सेटिंग'), findsOneWidget);
    await tap(tester, find.widgetWithText(ChoiceChip, 'English'));

    expect(find.text('Delete Account'), findsOneWidget);
    await tap(tester, find.widgetWithText(OutlinedButton, 'Logout'));
    await tap(tester, find.widgetWithText(FilledButton, 'Logout'));
    expect(find.text('Become a Member / Login'), findsOneWidget);
  });
}
