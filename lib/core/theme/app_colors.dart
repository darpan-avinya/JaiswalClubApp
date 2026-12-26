import 'package:material_ui/material_ui.dart';

/// Brand palette of one design option.
class AppPalette {
  const AppPalette({
    required this.primary,
    required this.secondary,
    required this.tertiary,
    required this.background,
    required this.header,
    required this.onHeader,
    required this.headerRing,
    required this.bar,
    required this.onBar,
  });

  final Color primary;
  final Color secondary;
  final Color tertiary;
  final Color background;

  /// The top of the login screen: its fill, text and rings.
  final Color header;
  final Color onHeader;
  final Color headerRing;

  /// The bar at the top of a screen and what is written on it.
  final Color bar;
  final Color onBar;
}

/// Design options offered to the client. This is a build-time choice, not a user setting: set [AppColors.active] to the approved one.
abstract final class AppPalettes {
  /// Theme A: colours taken from the Jaiswal Club logo.
  static const AppPalette clubGreen = AppPalette(
    primary: Color(0xFF0A7D3B),
    secondary: Color(0xFFFFD60A),
    tertiary: Color(0xFFE8740C),
    background: Color(0xFFF7FAF5),
    header: Color(0xFF055428),
    onHeader: Color(0xFFFFFFFF),
    headerRing: Color(0xFFFFD60A),
    bar: Color(0xFF0A7D3B),
    onBar: Color(0xFFFFFFFF),
  );

  /// Theme C: a lighter take on the logo colours.
  static const AppPalette lightGreen = AppPalette(
    primary: Color(0xFF238B52),
    secondary: Color(0xFFFFE26A),
    tertiary: Color(0xFFF39A45),
    background: Color(0xFFFCFEFB),
    header: Color(0xFFD8F3DD),
    onHeader: Color(0xFF17522F),
    headerRing: Color(0xFF238B52),
    bar: Color(0xFFE6F6E9),
    onBar: Color(0xFF1C6E41),
  );

  /// Theme B: maroon and gold on ivory.
  static const AppPalette royalMaroon = AppPalette(
    primary: Color(0xFF7A1F3D),
    secondary: Color(0xFFC9972B),
    tertiary: Color(0xFF1F5C57),
    background: Color(0xFFFBF6EE),
    header: Color(0xFF55122A),
    onHeader: Color(0xFFFFFFFF),
    headerRing: Color(0xFFC9972B),
    bar: Color(0xFFFBF6EE),
    onBar: Color(0xFF7A1F3D),
  );
}

/// Application color palette for Material 3 light and dark themes.
abstract final class AppColors {
  static const AppPalette active = AppPalettes.clubGreen;

  // Light scheme
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightError = Color(0xFFBA1A1A);

  // Dark scheme
  static const Color darkBackground = Color(0xFF121411);
  static const Color darkSurface = Color(0xFF1C1F1B);
  static const Color darkError = Color(0xFFFFB4AB);

  // Semantic accents
  static const Color success = Color(0xFF15803D);
  static const Color warning = Color(0xFFB45309);
  static const Color info = Color(0xFF0284C7);
}
