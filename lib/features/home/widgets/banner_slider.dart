import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/app_shimmer.dart';
import '../models/guest_home_model.dart';

/// Auto-advancing banners with page dots.
class BannerSlider extends StatefulWidget {
  const BannerSlider({super.key, required this.banners});

  final List<HomeBanner> banners;

  /// Grows with the system font size so large text is not cut off.
  static double heightOf(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(1) * 40 + 100;

  static const radius = BorderRadius.all(Radius.circular(18));

  @override
  State<BannerSlider> createState() => _BannerSliderState();
}

class _BannerSliderState extends State<BannerSlider> {
  final _controller = PageController();
  Timer? _timer;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void didUpdateWidget(BannerSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.banners.length != widget.banners.length) _startTimer();
  }

  /// Restarted on every page change, so a manual swipe gets the full interval.
  void _startTimer() {
    _timer?.cancel();
    if (widget.banners.length < 2) return;
    _timer = Timer(AppConstants.bannerInterval, () {
      if (!_controller.hasClients) return;
      _controller.animateToPage(
        (_page + 1) % widget.banners.length,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final height = BannerSlider.heightOf(context);

    return Column(
      children: [
        SizedBox(
          height: height,
          child: PageView(
            controller: _controller,
            onPageChanged: (page) {
              setState(() => _page = page);
              _startTimer();
            },
            children: [for (final b in widget.banners) _Banner(banner: b)],
          ),
        ),
        if (widget.banners.length > 1) ...[
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < widget.banners.length; i++)
                Container(
                  width: i == _page ? 18 : 7,
                  height: 7,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: i == _page ? colors.primary : colors.outlineVariant,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.banner});

  final HomeBanner banner;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final url = banner.imageUrl;
    final text = Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            banner.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleLarge?.copyWith(
              color: colors.onPrimary,
            ),
          ),
          if (banner.subtitle.isNotEmpty)
            Text(
              banner.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onPrimary,
              ),
            ),
        ],
      ),
    );

    return ClipRRect(
      borderRadius: BannerSlider.radius,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.lerp(colors.primary, colors.scrim, 0.3)!,
              colors.primary,
            ],
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Decorative ring from the approved design.
            Positioned(
              right: -34,
              top: -34,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: colors.secondary.withValues(alpha: 0.55),
                    width: 16,
                  ),
                ),
              ),
            ),
            if (url == null)
              text
            else
              Image.network(
                url,
                fit: BoxFit.cover,
                color: colors.scrim.withValues(alpha: 0.35),
                colorBlendMode: BlendMode.darken,
                // A shimmer the size of the banner until the picture is here.
                frameBuilder: (_, image, frame, wasSynchronouslyLoaded) =>
                    frame == null && !wasSynchronouslyLoaded
                    ? const AppShimmer()
                    : Stack(fit: StackFit.expand, children: [image, text]),
                errorBuilder: (_, _, _) => text,
              ),
          ],
        ),
      ),
    );
  }
}
