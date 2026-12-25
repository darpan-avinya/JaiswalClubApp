import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../shared/widgets/back_to_home_scope.dart';

/// Bottom navigation around a set of tab branches.
class TabShell extends StatelessWidget {
  const TabShell({
    super.key,
    required this.shell,
    required this.destinations,
    this.homeIndex = 0,
  });

  final StatefulNavigationShell shell;
  final List<NavigationDestination> destinations;

  /// Tab that the back button returns to.
  final int homeIndex;

  @override
  Widget build(BuildContext context) {
    return BackToHomeScope(
      shell: shell,
      homeIndex: homeIndex,
      child: Scaffold(
        body: shell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: shell.currentIndex,
          destinations: destinations,
          onDestinationSelected: (i) =>
              shell.goBranch(i, initialLocation: i == shell.currentIndex),
        ),
      ),
    );
  }
}
