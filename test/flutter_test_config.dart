import 'dart:async';

import 'package:jaiswal_club/features/auth/widgets/login_rings.dart';

/// Runs before every test file.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  // An endless animation would keep `pumpAndSettle` waiting for ever.
  LoginRings.animate = false;
  await testMain();
}
