import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:jaiswal_club/core/theme/app_theme.dart';
import 'package:jaiswal_club/l10n/app_localizations.dart';
import 'package:jaiswal_club/shared/widgets/app_bottom_sheet.dart';
import 'package:jaiswal_club/shared/widgets/app_dialog.dart';
import 'package:jaiswal_club/shared/widgets/app_snack_bar.dart';

void main() {
  Future<BuildContext> pumpHost(WidgetTester tester) async {
    late BuildContext host;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('en'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        home: Scaffold(
          body: Builder(
            builder: (context) {
              host = context;
              return const SizedBox.expand();
            },
          ),
        ),
      ),
    );
    return host;
  }

  testWidgets('snack bar floats and shows the message', (tester) async {
    final context = await pumpHost(tester);
    AppSnackBar.show(context, 'Saved', type: AppSnackType.success);
    await tester.pumpAndSettle();
    expect(find.text('Saved'), findsOneWidget);
    expect(Theme.of(context).snackBarTheme.behavior, SnackBarBehavior.floating);
  });

  testWidgets('dialog shows a message and closes', (tester) async {
    final context = await pumpHost(tester);
    showAppDialog(context, title: 'Title', message: 'Message');
    await tester.pumpAndSettle();
    expect(find.text('Message'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Message'), findsNothing);
  });

  testWidgets('confirm sheet returns true only when confirmed', (tester) async {
    final context = await pumpHost(tester);
    for (final (finder, expected) in [
      (find.text('Delete'), true),
      (find.text('Cancel'), false),
      (null, false), // tap outside
    ]) {
      final result = showAppConfirmSheet(
        context,
        icon: Icons.delete_outline,
        title: 'Title',
        message: 'Message',
        confirmLabel: 'Delete',
        destructive: true,
      );
      await tester.pumpAndSettle();
      // The barrier's centre is under the sheet, so tap near the top.
      if (finder == null) {
        await tester.tapAt(const Offset(10, 10));
      } else {
        await tester.tap(finder);
      }
      await tester.pumpAndSettle();
      expect(await result, expected);
    }
  });

  testWidgets('bottom sheet has a title and closes', (tester) async {
    final context = await pumpHost(tester);
    showAppBottomSheet<void>(
      context,
      title: 'Filter',
      builder: (_) => const Text('Content'),
    );
    await tester.pumpAndSettle();
    expect(find.text('Filter'), findsOneWidget);
    expect(find.text('Content'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.text('Content'), findsNothing);
  });

  test('screens use only the common snack bar, dialog and bottom sheet', () {
    final raw = RegExp(
      r'\b(SnackBar|AlertDialog|SimpleDialog|Dialog|showDialog|'
      r'showGeneralDialog|showModalBottomSheet|showBottomSheet)\b\s*[(<]',
    );
    final offenders = [
      for (final file in Directory('lib').listSync(recursive: true))
        if (file is File &&
            file.path.endsWith('.dart') &&
            !file.path.startsWith('lib/shared/widgets/') &&
            !file.path.startsWith('lib/l10n/') &&
            raw.hasMatch(file.readAsStringSync()))
          file.path,
    ];
    expect(offenders, isEmpty);
  });
}
