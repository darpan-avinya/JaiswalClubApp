import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

/// What the message means; decides the colour and icon.
enum AppSnackType { info, success, warning, error }

/// The only way to show a snack bar in the app.
abstract final class AppSnackBar {
  static void show(
    BuildContext context,
    String message, {
    AppSnackType type = AppSnackType.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    final colors = Theme.of(context).colorScheme;
    final (background, foreground, icon) = switch (type) {
      AppSnackType.info => (
        colors.inverseSurface,
        colors.onInverseSurface,
        Icons.info_outline,
      ),
      AppSnackType.success => (
        AppColors.success,
        Colors.white,
        Icons.check_circle_outline,
      ),
      AppSnackType.warning => (
        AppColors.warning,
        Colors.white,
        Icons.warning_amber_rounded,
      ),
      AppSnackType.error => (colors.error, colors.onError, Icons.error_outline),
    };

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: background,
          duration: duration,
          content: Row(
            children: [
              Icon(icon, color: foreground, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(message, style: TextStyle(color: foreground)),
              ),
            ],
          ),
        ),
      );
  }
}
