import 'package:material_ui/material_ui.dart';

/// Application color palette for Material 3 light and dark themes.
abstract final class AppColors {
  static const Color seed = Color(0xFF1E56A0);

  // Light scheme
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightError = Color(0xFFBA1A1A);

  // Dark scheme
  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkSurface = Color(0xFF1E293B);
  static const Color darkError = Color(0xFFFFB4AB);

  // Semantic accents
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFD97706);
  static const Color info = Color(0xFF0284C7);
}
