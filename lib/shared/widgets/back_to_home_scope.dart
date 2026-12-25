import 'dart:async';

import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import 'app_snack_bar.dart';

/// Android back button for a tab shell: another tab goes to the home tab; on
/// the home tab a second press within [exitWindow] closes the app.
class BackToHomeScope extends StatefulWidget {
  const BackToHomeScope({
    super.key,
    required this.shell,
    required this.child,
    this.homeIndex = 0,
  });

  static const Duration exitWindow = Duration(seconds: 2);

  final StatefulNavigationShell shell;
  final int homeIndex;
  final Widget child;

  @override
  State<BackToHomeScope> createState() => _BackToHomeScopeState();
}

class _BackToHomeScopeState extends State<BackToHomeScope> {
  Timer? _exitTimer;

  @override
  void didUpdateWidget(BackToHomeScope oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Changing tabs cancels a pending exit.
    if (widget.shell.currentIndex != widget.homeIndex) _exitTimer?.cancel();
  }

  @override
  void dispose() {
    _exitTimer?.cancel();
    super.dispose();
  }

  void _onBack(bool didPop, Object? result) {
    if (didPop) return;
    if (widget.shell.currentIndex != widget.homeIndex) {
      widget.shell.goBranch(widget.homeIndex);
    } else if (_exitTimer?.isActive ?? false) {
      SystemNavigator.pop();
    } else {
      _exitTimer = Timer(BackToHomeScope.exitWindow, () {});
      AppSnackBar.show(
        context,
        AppLocalizations.of(context).pressBackToExit,
        duration: BackToHomeScope.exitWindow,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: _onBack,
      child: widget.child,
    );
  }
}
