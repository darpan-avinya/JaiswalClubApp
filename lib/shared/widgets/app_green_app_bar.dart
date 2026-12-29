import 'package:material_ui/material_ui.dart';

/// The bar of a tab: [title] and [actions]. Its green comes from the theme.
class AppGreenAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AppGreenAppBar({
    super.key,
    required this.title,
    this.actions = const [],
  });

  final String title;
  final List<Widget> actions;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      actions: [...actions, const SizedBox(width: 4)],
    );
  }
}
