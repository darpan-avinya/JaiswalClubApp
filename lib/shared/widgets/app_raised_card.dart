import 'package:material_ui/material_ui.dart';

/// A white card with a soft shadow.
class AppRaisedCard extends StatelessWidget {
  const AppRaisedCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surface,
      elevation: 6,
      shadowColor: colors.shadow.withValues(alpha: 0.18),
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}
