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
    this.visibleTabs,
  });

  final StatefulNavigationShell shell;
  final List<NavigationDestination> destinations;

  /// Tab that the back button returns to.
  final int homeIndex;

  /// Branches to offer, for users who may not open all of them. `null` shows
  /// every tab. [destinations] has one entry per branch.
  final List<int>? visibleTabs;

  @override
  Widget build(BuildContext context) {
    final tabs =
        visibleTabs ?? [for (var i = 0; i < destinations.length; i++) i];
    final selected = tabs.indexOf(shell.currentIndex);
    return BackToHomeScope(
      shell: shell,
      homeIndex: homeIndex,
      child: Scaffold(
        body: shell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: selected < 0 ? 0 : selected,
          destinations: [for (final i in tabs) destinations[i]],
          onDestinationSelected: (i) => shell.goBranch(
            tabs[i],
            initialLocation: tabs[i] == shell.currentIndex,
          ),
        ),
      ),
    );
  }
}
