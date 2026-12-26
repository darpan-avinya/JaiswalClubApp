import 'package:material_ui/material_ui.dart';

/// Two fields side by side, or one under the other on a very narrow screen or
/// with large system text.
class AppFieldRow extends StatelessWidget {
  const AppFieldRow(this.first, this.second, {super.key});

  final Widget first;
  final Widget second;

  @override
  Widget build(BuildContext context) {
    final largeText = MediaQuery.textScalerOf(context).scale(10) > 13;
    return LayoutBuilder(
      builder: (context, constraints) => largeText || constraints.maxWidth < 300
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [first, const SizedBox(height: 14), second],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: first),
                const SizedBox(width: 10),
                Expanded(child: second),
              ],
            ),
    );
  }
}
