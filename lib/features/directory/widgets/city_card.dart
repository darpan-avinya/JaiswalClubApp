import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/app_image.dart';
import '../../../shared/widgets/app_raised_card.dart';
import '../models/directory_models.dart';

/// A city as a picture with its name over it: the server's photo, or a drawn
/// skyline until one is added.
class CityCard extends StatelessWidget {
  const CityCard({
    super.key,
    required this.city,
    required this.index,
    this.onTap,
  });

  final DirectoryCity city;

  /// Picks the drawn picture, so that neighbours differ.
  final int index;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final photo = city.imageUrl;

    return AppRaisedCard(
      child: SizedBox(
        height: 112,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (photo == null)
              CustomPaint(painter: _Skyline(index))
            else
              AppImage(
                url: photo,
                icon: Icons.location_city_outlined,
                radius: 0,
              ),
            // Keeps the name readable on any picture.
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                  colors: [
                    colors.scrim.withValues(alpha: 0),
                    colors.scrim.withValues(alpha: 0.7),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 12,
              right: 12,
              bottom: 10,
              child: Text(
                city.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: colors.onPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Material(
              type: MaterialType.transparency,
              child: InkWell(onTap: onTap),
            ),
          ],
        ),
      ),
    );
  }
}

class _Skyline extends CustomPainter {
  const _Skyline(this.index);

  final int index;

  @override
  void paint(Canvas canvas, Size size) {
    final (sky, building) = AppColors.cityArt[index % AppColors.cityArt.length];
    canvas.drawRect(Offset.zero & size, Paint()..color = sky);
    // The sun moves from card to card.
    canvas.drawCircle(
      Offset(size.width * (0.2 + index * 0.29 % 0.65), size.height * 0.26),
      size.height * 0.13,
      Paint()..color = AppColors.active.onHeader.withValues(alpha: 0.65),
    );

    final paint = Paint()..color = building;
    final step = size.width / 7;
    for (var i = 0; i < 7; i++) {
      final height = size.height * (26 + (i * 37 + index * 23) % 34) / 108;
      final block = Rect.fromLTWH(
        i * step,
        size.height - height,
        step * 0.84,
        height,
      );
      canvas.drawRect(block, paint);
      // Some carry a dome.
      if ((i + index) % 3 == 0) {
        canvas.drawOval(
          Rect.fromCenter(
            center: block.topCenter,
            width: block.width,
            height: block.width,
          ),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_Skyline old) => old.index != index;
}
