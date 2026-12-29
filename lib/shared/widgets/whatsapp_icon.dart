import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// The WhatsApp logo, used wherever WhatsApp is offered.
class WhatsAppIcon extends StatelessWidget {
  const WhatsAppIcon({super.key, this.size = 22});

  static const asset = 'assets/svg/WhatsApp.svg';

  final double size;

  @override
  Widget build(BuildContext context) =>
      SvgPicture.asset(asset, width: size, height: size);
}
