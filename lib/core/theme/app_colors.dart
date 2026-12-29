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
  });

  final Color primary;
  final Color secondary;
  final Color tertiary;
  final Color background;

  /// The top of the login screen: its fill, text and rings.
  final Color header;
  final Color onHeader;
  final Color headerRing;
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

  // The large card of each Home screen, kept apart from the green bar.
  // Each is a light fill and the ink written on it.
  static const List<Color> matrimony = [Color(0xFFFFF0F4), Color(0xFFFFD6E2)];
  static const Color onMatrimony = Color(0xFFA3285A);
  static const List<Color> events = [Color(0xFFFFF7E6), Color(0xFFFFE3B8)];
  static const Color onEvents = Color(0xFF9A4A05);

  // Drawn city pictures, as a sky and its buildings, for a city with no photo.
  static const List<(Color, Color)> cityArt = [
    (Color(0xFFF7A35C), Color(0xFF8A3B12)),
    (Color(0xFF5AA9E6), Color(0xFF14457A)),
    (Color(0xFF57C28A), Color(0xFF0B5A34)),
    (Color(0xFFB58CE8), Color(0xFF45267A)),
    (Color(0xFFF2C14E), Color(0xFF8A5A00)),
    (Color(0xFFEF7B85), Color(0xFF7A1F33)),
  ];

  // Semantic accents
  static const Color success = Color(0xFF15803D);
  static const Color warning = Color(0xFFB45309);
  static const Color info = Color(0xFF0284C7);
}
