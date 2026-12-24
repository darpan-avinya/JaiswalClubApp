import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jaiswal_club/core/constants/app_constants.dart';
import 'package:jaiswal_club/core/theme/app_theme.dart';
import 'package:jaiswal_club/features/auth/screens/splash_screen.dart';

void main() {
  testWidgets('SplashScreen renders app title and loading indicator', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const SplashScreen()),
    );

    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
