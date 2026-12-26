import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jaiswal_club/shared/widgets/app_loading_indicator.dart';
import 'package:jaiswal_club/core/theme/app_theme.dart';
import 'package:jaiswal_club/features/auth/screens/splash_screen.dart';
import 'package:jaiswal_club/l10n/app_localizations.dart';

void main() {
  testWidgets('SplashScreen renders app title and credit, without a loader', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('gu'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        home: const SplashScreen(),
      ),
    );

    expect(find.text('જાયસ્વાલ ક્લબ'), findsOneWidget);
    expect(find.text('Anant Jaiswal'), findsOneWidget);
    expect(find.byType(AppLoader), findsNothing);
    final middle = tester.getCenter(find.byType(Scaffold)).dx;
    expect(tester.getCenter(find.byType(Image)).dx, closeTo(middle, 1));
    expect(tester.getCenter(find.text('Anant Jaiswal')).dx, closeTo(middle, 1));
  });
}
