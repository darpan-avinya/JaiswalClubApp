import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:jaiswal_club/features/auth/widgets/login_rings.dart';

void main() {
  Widget rings({bool reduceMotion = false}) => MediaQuery(
    data: MediaQueryData(disableAnimations: reduceMotion),
    child: const Directionality(
      textDirection: TextDirection.ltr,
      child: LoginRings(
        color: Colors.white,
        centreFromTop: 100,
        firstRadius: 80,
        child: SizedBox.expand(),
      ),
    ),
  );

  testWidgets('rings move, unless the phone asks for less motion', (
    tester,
  ) async {
    LoginRings.animate = true;
    addTearDown(() => LoginRings.animate = false);

    await tester.pumpWidget(rings());
    expect(tester.hasRunningAnimations, isTrue);

    await tester.pumpWidget(rings(reduceMotion: true));
    await tester.pumpAndSettle();
    expect(tester.hasRunningAnimations, isFalse);
  });
}
