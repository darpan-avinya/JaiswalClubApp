import 'package:material_ui/material_ui.dart';

typedef QuickMenuItem = ({IconData icon, String label, VoidCallback onTap});

/// Grid of shortcuts, four to a row unless [columns] says otherwise. Rows grow to fit long translated labels.
class QuickMenu extends StatelessWidget {
  const QuickMenu({super.key, required this.items, this.columns = 4});

  final List<QuickMenuItem> items;
  final int columns;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return LayoutBuilder(
      builder: (context, box) => Wrap(
        runSpacing: 12,
        children: [
          for (final item in items)
            SizedBox(
              width: box.maxWidth / columns,
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: item.onTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 6,
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: colors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Icon(item.icon, color: colors.primary),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.label,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
