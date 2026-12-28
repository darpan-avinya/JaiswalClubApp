import 'package:material_ui/material_ui.dart';

/// A person's photo, or their first letter when there is none.
class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    required this.name,
    this.imageUrl,
    this.radius = 22,
  });

  final String name;
  final String? imageUrl;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final url = imageUrl;
    // characters keeps a Gujarati or Hindi letter and its vowel together.
    final initial = name.trim().characters.take(1).toString().toUpperCase();
    return CircleAvatar(
      radius: radius,
      backgroundColor: colors.primaryContainer,
      foregroundColor: colors.onPrimaryContainer,
      foregroundImage: url == null ? null : NetworkImage(url),
      child: Text(initial, style: TextStyle(fontSize: radius * 0.8)),
    );
  }
}
