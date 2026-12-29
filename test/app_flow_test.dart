import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jaiswal_club/app.dart';
import 'package:jaiswal_club/core/constants/app_constants.dart';
import 'package:jaiswal_club/core/di/injection_container.dart';

import 'support/test_app.dart';

/// Walks the whole skeleton with mock data: first launch to logout.
void main() {
  testWidgets('language, guest tabs, login, member tabs, logout', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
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

    Future<void> tap(Finder finder) async {
      // Lets a button enable itself after typing.
      await tester.pump();
      await tester.tap(finder.first);
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(const JaiswalClubApp());
    // The splash screen stays for its full duration.
    await tester.pump(AppConstants.splashMinDuration);
    await tester.pumpAndSettle();
    expect(find.text('Choose your language'), findsOneWidget);

    await tap(find.text('ગુજરાતી'));
    expect(find.text('તમારી ભાષા પસંદ કરો'), findsOneWidget);
    await tap(find.byType(FilledButton));

    // Guest Home shows server content and follows the language.
    expect(find.text('એકતા • સમાનતા • સંસ્કૃતિ'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('વાર્ષિક સામાન્ય સભા'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('2027'), findsOneWidget);
    await tap(find.byIcon(Icons.translate));
    await tap(find.text('English'));
    await tap(find.byType(FilledButton));
    await tester.drag(find.byType(ListView), const Offset(0, 2000));
    await tester.pumpAndSettle();
    expect(find.text('Unity • Equality • Culture'), findsOneWidget);
    await tap(find.byIcon(Icons.translate));
    await tap(find.text('ગુજરાતી'));
    await tap(find.byType(FilledButton));

    // Back on the home tab asks once before leaving the app.
    final platformCalls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        platformCalls.add(call.method);
        return null;
      },
    );
    Future<void> back() async {
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
    }

    const exitHint = 'બહાર નીકળવા ફરી back દબાવો';

    // Back on another tab returns to home without the hint.
    await tap(find.text('ગેલેરી'));
    await back();
    expect(find.text('એકતા • સમાનતા • સંસ્કૃતિ'), findsOneWidget);
    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      0,
    );
    expect(find.text(exitHint), findsNothing);

    await back();
    expect(find.text(exitHint), findsOneWidget);
    expect(platformCalls, isNot(contains('SystemNavigator.pop')));
    // Too late: the hint is shown again instead of exiting.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    await back();
    expect(platformCalls, isNot(contains('SystemNavigator.pop')));
    await back();
    expect(platformCalls, contains('SystemNavigator.pop'));
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Guest: events are open without login.
    await tap(find.text('ઇવેન્ટ'));
    // Sunday's event is never in the past.
    await tester.scrollUntilVisible(
      find.text('મહિલા મિલન'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tap(find.text('મહિલા મિલન'));
    expect(find.text('ઇવેન્ટ વિગત'), findsOneWidget);
    await tap(find.byType(BackButton));

    await tap(find.text('લૉગિન'));
    // A wrong OTP keeps the user on the OTP step; the right one signs in.
    await tester.enterText(find.byType(TextFormField), '9000000000');
    await tap(find.byType(FilledButton));
    await tester.enterText(find.byType(TextFormField), '0000');
    await tap(find.byType(FilledButton));
    expect(find.text('ચકાસો'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), '1234');
    await tap(find.byType(FilledButton));
    expect(find.byIcon(Icons.notifications_outlined), findsOneWidget);

    // Members: back also returns to the home tab first.
    // Logout lives in Menu and Settings; Home has the notification bell.
    expect(find.byIcon(Icons.logout), findsNothing);
    expect(find.byIcon(Icons.notifications_outlined), findsOneWidget);

    await tap(find.text('મેનુ'));
    await back();
    expect(find.byIcon(Icons.notifications_outlined), findsOneWidget);

    await tap(find.text('મેનુ'));
    // Logout asks first; cancel keeps the user signed in.
    await tap(find.byIcon(Icons.logout));
    expect(find.text('શું તમે ખરેખર લૉગઆઉટ કરવા માંગો છો?'), findsOneWidget);
    await tap(find.text('રદ કરો'));
    expect(find.text('મેનુ'), findsWidgets);
    await tap(find.byIcon(Icons.logout));
    await tap(find.widgetWithText(FilledButton, 'લૉગઆઉટ'));
    expect(find.text('લૉગિન'), findsOneWidget);
    expect(find.text('મેનુ'), findsNothing);
  });
}
