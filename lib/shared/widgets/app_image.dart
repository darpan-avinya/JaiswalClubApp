import 'package:material_ui/material_ui.dart';

import 'app_shimmer.dart';

/// A server picture, with a tinted box and [icon] when there is none.
class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    this.url,
    this.icon = Icons.image_outlined,
    this.height,
    this.radius = 14,
    this.fit = BoxFit.cover,
  });

  final String? url;
  final IconData icon;
  final double? height;
  final double radius;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final placeholder = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.primaryContainer, colors.surface],
        ),
      ),
      child: Center(
        child: Icon(icon, size: 36, color: colors.onPrimaryContainer),
      ),
    );
    final address = url;

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: double.infinity,
        height: height,
        child: address == null
            ? placeholder
            : Image.network(
                address,
                fit: fit,
                frameBuilder: (_, image, frame, wasSynchronouslyLoaded) =>
                    frame == null && !wasSynchronouslyLoaded
                    ? const AppShimmer()
                    : image,
                errorBuilder: (_, _, _) => placeholder,
              ),
      ),
    );
  }
}
