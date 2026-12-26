import 'package:material_ui/material_ui.dart';

/// The rings behind the login logo.
/// They ripple outwards from the logo.
class LoginRings extends StatefulWidget {
  const LoginRings({
    super.key,
    required this.color,
    required this.centreFromTop,
    required this.firstRadius,
    required this.child,
  });

  /// Tests turn this off, as an endless animation never settles.
  static bool animate = true;

  /// Time for one ring to reach the place of the next.
  static const Duration period = Duration(milliseconds: 2200);

  final Color color;
  final double centreFromTop;
  final double firstRadius;
  final Widget child;

  @override
  State<LoginRings> createState() => _LoginRingsState();
}

class _LoginRingsState extends State<LoginRings>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: LoginRings.period,
  );
  bool _moving = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Phones set to reduce motion get still rings.
    _moving = LoginRings.animate && !MediaQuery.disableAnimationsOf(context);
    if (!_moving) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _RingsPainter(
        color: widget.color,
        centreFromTop: widget.centreFromTop,
        firstRadius: widget.firstRadius,
        phase: _moving ? _controller : null,
      ),
      // Only the rings repaint on each frame.
      child: RepaintBoundary(child: widget.child),
    );
  }
}

class _RingsPainter extends CustomPainter {
  _RingsPainter({
    required this.color,
    required this.centreFromTop,
    required this.firstRadius,
    required this.phase,
  }) : super(repaint: phase);

  static const _count = 7;
  static const _gap = 44.0;

  final Color color;
  final double centreFromTop;
  final double firstRadius;

  /// 0 to 1 while animating, `null` for still rings.
  final Animation<double>? phase;

  @override
  void paint(Canvas canvas, Size size) {
    final centre = Offset(size.width / 2, centreFromTop);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final t = phase?.value;
    for (var i = 0; i < _count; i++) {
      // Each ring grows into the next one's place, so the loop has no jump.
      final step = i + (t ?? 0);
      var alpha = (0.5 - step * 0.07).clamp(t == null ? 0.08 : 0.0, 0.5);
      // A new ring fades in at the logo.
      if (t != null && i == 0) alpha *= t;
      paint.color = color.withValues(alpha: alpha);
      canvas.drawCircle(centre, firstRadius + step * _gap, paint);
    }
  }

  @override
  bool shouldRepaint(_RingsPainter old) =>
      old.color != color ||
      old.centreFromTop != centreFromTop ||
      old.firstRadius != firstRadius ||
      old.phase != phase;
}
