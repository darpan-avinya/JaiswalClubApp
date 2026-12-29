import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jaiswal_club/app.dart';
import 'package:jaiswal_club/core/constants/app_constants.dart';
import 'package:jaiswal_club/core/di/injection_container.dart';
import 'package:jaiswal_club/shared/widgets/app_date_field.dart';
import 'package:jaiswal_club/shared/widgets/app_field_frame.dart';
import 'package:jaiswal_club/shared/widgets/app_select_field.dart';
import 'package:jaiswal_club/shared/widgets/app_text_field.dart';

import 'support/test_app.dart';

void main() {
  testWidgets('a new number registers, then views and edits its profile', (
    tester,
  ) async {
    // A small phone, so layouts that overflow fail here.
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // Android's three navigation buttons cover the bottom of the screen.
    tester.view.padding = const FakeViewPadding(bottom: 48);
    tester.view.viewPadding = const FakeViewPadding(bottom: 48);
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

    Future<void> tap(Finder finder) async {
      await tester.ensureVisible(finder.first);
      await tester.pumpAndSettle();
      await tester.tap(finder.first);
      await tester.pumpAndSettle();
    }

    Future<void> choose(String label, String option) async {
      await tap(
        find.descendant(
          of: find.ancestor(
            of: find.text(label),
            matching: find.byType(AppFieldFrame),
          ),
          matching: find.byType(InputDecorator),
        ),
      );
      await tap(find.text(option));
    }

    Finder field(String label) => find.descendant(
      of: find.widgetWithText(AppTextField, label),
      matching: find.byType(TextFormField),
    );

    await tester.pumpWidget(const JaiswalClubApp());
    await tester.pump(AppConstants.splashMinDuration);
    await tester.pumpAndSettle();
    await tap(find.text('Login'));

    // Too short an OTP is caught on the phone.
    // The buttons stay off until every digit is typed.
    bool enabled() =>
        tester.widget<FilledButton>(find.byType(FilledButton)).onPressed !=
        null;
    await tester.enterText(find.byType(TextFormField), '777777777');
    await tester.pump();
    expect(enabled(), isFalse);
    await tester.enterText(find.byType(TextFormField), '7777777777');
    await tester.pump();
    expect(enabled(), isTrue);
    await tap(find.byType(FilledButton));
    await tester.enterText(find.byType(TextFormField), '12');
    await tester.pump();
    expect(enabled(), isFalse);
    // The keyboard's done key still says what is missing.
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text('Enter the 4 digit OTP'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), '1234');
    await tap(find.byType(FilledButton));

    // The new number continues to registration.
    expect(find.byType(AppDateField), findsOneWidget);
    expect(find.text('+91 7777777777'), findsOneWidget);
    await tap(find.widgetWithText(FilledButton, 'Register'));
    expect(find.text('Required'), findsNWidgets(7));
    // The button stays clear of the navigation buttons.
    final register = find.widgetWithText(FilledButton, 'Register');
    await tester.ensureVisible(register);
    await tester.pumpAndSettle();
    expect(tester.getRect(register).bottom, lessThanOrEqualTo(640 - 48));
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // The photo can come from the camera or the gallery; both are optional.
    await tap(find.byTooltip('Add photo'));
    expect(find.text('Take a photo'), findsOneWidget);
    expect(find.text('Choose from gallery'), findsOneWidget);
    await tap(find.byIcon(Icons.close));
    expect(find.text('Refer code (optional)'), findsNothing);

    await tester.enterText(field('First name *'), 'Asha');
    await tester.enterText(field('Surname *'), 'Jaiswal');
    await tap(find.byType(AppDateField));
    await tap(find.text('OK'));
    await choose('Gender *', 'Female');
    await choose('State *', 'Gujarat');
    await choose('City *', 'Surat');
    await choose('Group *', 'Women');
    expect(find.byType(AppSelectField<int>), findsNWidgets(5));
    await tap(find.widgetWithText(FilledButton, 'Register'));

    expect(find.textContaining('Waiting for admin approval'), findsOneWidget);
    expect(find.text('Menu'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // Home says the account is not approved, and can ask again.
    expect(find.text('Waiting for approval'), findsOneWidget);
    await tap(find.text('Check again'));
    expect(find.textContaining('Not approved yet'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await tap(find.text('Menu'));
    await tap(find.text('View profile'));
    expect(find.text('Asha Jaiswal'), findsOneWidget);
    // No photo: the first letters of the name stand for it.
    expect(find.text('AJ'), findsOneWidget);
    expect(find.text('Waiting for approval'), findsOneWidget);
    expect(find.text('Surat, Gujarat'), findsOneWidget);

    // The list builds the button only when it is scrolled near.
    await tester.scrollUntilVisible(
      find.widgetWithText(FilledButton, 'Edit Profile'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tap(find.widgetWithText(FilledButton, 'Edit Profile'));
    await tester.enterText(field('First name *'), 'Aasha');
    // Let the field scroll into view before scrolling to the button.
    await tester.pumpAndSettle();
    await tap(find.widgetWithText(FilledButton, 'Save'));
    expect(find.text('Profile saved'), findsOneWidget);
    // Back up to the name, which the list dropped while scrolled down.
    await tester.scrollUntilVisible(
      find.text('Aasha Jaiswal'),
      -200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Aasha Jaiswal'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });
}
