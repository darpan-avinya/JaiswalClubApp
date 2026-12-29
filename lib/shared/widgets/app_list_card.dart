import 'package:material_ui/material_ui.dart';

/// A card row: round icon or avatar, title, subtitle and an end widget.
class AppListCard extends StatelessWidget {
  const AppListCard({
    super.key,
    required this.title,
    this.subtitle,
    this.subtitleMaxLines,
    this.icon,
    this.leading,
    this.trailing = const Icon(Icons.chevron_right),
    this.onTap,
  });

  final String title;
  final String? subtitle;

  /// Cuts a long [subtitle] short.
  final int? subtitleMaxLines;

  /// Used when there is no [leading] widget.
  final IconData? icon;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading:
            leading ??
            CircleAvatar(
              backgroundColor: colors.primaryContainer,
              foregroundColor: colors.onPrimaryContainer,
              child: Icon(icon),
            ),
        title: Text(title),
        subtitle: subtitle == null
            ? null
            : Text(
                subtitle!,
                maxLines: subtitleMaxLines,
                overflow: subtitleMaxLines == null
                    ? null
                    : TextOverflow.ellipsis,
              ),
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }
}
