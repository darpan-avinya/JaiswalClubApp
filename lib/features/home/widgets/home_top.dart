import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/app_raised_card.dart';
import 'quick_menu.dart';

/// The green bar of Home and Menu: a picture, [title] with a small [greeting]
/// over it or a [subtitle] under it, and one button.
class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({
    super.key,
    required this.leading,
    required this.title,
    this.greeting,
    this.subtitle,
    required this.actionIcon,
    required this.actionTooltip,
    required this.onAction,
    this.onTitleTap,
  });

  final Widget leading;
  final String title;
  final String? greeting;
  final String? subtitle;
  final IconData actionIcon;
  final String actionTooltip;
  final VoidCallback onAction;
  final VoidCallback? onTitleTap;

  static const _height = 76.0;

  Widget _small(BuildContext context, String text) => Text(
    text,
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: Theme.of(context).textTheme.bodySmall
        ?.copyWith(color: AppColors.active.onHeader.withValues(alpha: 0.8)),
  );

  @override
  Size get preferredSize => const Size.fromHeight(_height);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const palette = AppColors.active;
    return AppBar(
      toolbarHeight: _height,
      backgroundColor: palette.header,
      foregroundColor: palette.onHeader,
      scrolledUnderElevation: 0,
      titleSpacing: 16,
      title: InkWell(
        onTap: onTitleTap,
        child: Row(
          children: [
            leading,
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (greeting case final text?) _small(context, text),
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: palette.onHeader,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (subtitle case final text?) _small(context, text),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          tooltip: actionTooltip,
          style: IconButton.styleFrom(
            backgroundColor: palette.onHeader.withValues(alpha: 0.14),
          ),
          icon: Icon(actionIcon),
          onPressed: onAction,
        ),
        const SizedBox(width: 12),
      ],
    );
  }
}

/// The body under a [HomeAppBar], in a [Scaffold] filled with the bar's green.
/// The page colour starts a little below the bar: where the bar's edge falls
/// inside a pixel, a light colour behind it would show as a line.
class HomeBody extends StatelessWidget {
  const HomeBody({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      Positioned.fill(
        top: 2,
        child: ColoredBox(color: Theme.of(context).scaffoldBackgroundColor),
      ),
      child,
    ],
  );
}

/// The end of the green top, behind the first card of the list. It goes in a
/// [Stack] that does not clip: pulling the list down must not open a gap under
/// the bar, so the green also reaches far up.
class HomeTopEnd extends StatelessWidget {
  const HomeTopEnd({super.key});

  @override
  Widget build(BuildContext context) => Positioned(
    top: -1000,
    left: 0,
    right: 0,
    height: 1046,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.active.header,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
    ),
  );
}

/// The shortcuts of a Home screen: the first one large, the next two beside it
/// and the rest in a row under them. It hangs over the end of the green top.
class HomeShortcuts extends StatelessWidget {
  const HomeShortcuts({
    super.key,
    required this.items,
    required this.featureColors,
    required this.featureInk,
    required this.featureSubtitle,
  });

  final List<QuickMenuItem> items;

  /// The fill, ink and second line of the large card.
  final List<Color> featureColors;
  final Color featureInk;
  final String featureSubtitle;

  static const _gap = 10.0;

  @override
  Widget build(BuildContext context) {
    // Fewer than three, as for a moment while signing out, are plain tiles.
    final featured = items.length >= 3;
    final rest = featured ? items.sublist(3) : items;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        const HomeTopEnd(),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Column(
            children: [
              if (featured)
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        flex: 2,
                        child: _FeatureCard(
                          item: items.first,
                          colors: featureColors,
                          ink: featureInk,
                          subtitle: featureSubtitle,
                        ),
                      ),
                      const SizedBox(width: _gap),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(child: _Tile(item: items[1])),
                            const SizedBox(height: _gap),
                            Expanded(child: _Tile(item: items[2])),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              for (var start = 0; start < rest.length; start += 4) ...[
                if (featured || start > 0) const SizedBox(height: _gap),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final (i, item)
                          in rest.skip(start).take(4).indexed) ...[
                        if (i > 0) const SizedBox(width: _gap),
                        Expanded(child: _Tile(item: item)),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.item,
    required this.colors,
    required this.ink,
    required this.subtitle,
  });

  final QuickMenuItem item;
  final List<Color> colors;
  final Color ink;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppRaisedCard(
      child: Ink(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: colors,
          ),
        ),
        child: InkWell(
          onTap: item.onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 156),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(item.icon, size: 40, color: ink),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.label,
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: ink,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: ink.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.item});

  final QuickMenuItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppRaisedCard(
      child: InkWell(
        onTap: item.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item.icon, color: theme.colorScheme.primary),
              const SizedBox(height: 6),
              Text(
                item.label,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
