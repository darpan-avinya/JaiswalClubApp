import 'package:material_ui/material_ui.dart';

import 'app_error_view.dart';
import 'app_loading_indicator.dart';

/// Last item of a paged list. A list builds it only when the user gets near the
/// end, which is when it asks for the next page. Give it a key that changes
/// with every page, such as the number of items.
class AppLoadMore extends StatefulWidget {
  const AppLoadMore({super.key, required this.onLoad, this.errorMessage});

  final VoidCallback onLoad;

  /// Set when the next page failed; then it waits for a tap.
  final String? errorMessage;

  @override
  State<AppLoadMore> createState() => _AppLoadMoreState();
}

class _AppLoadMoreState extends State<AppLoadMore> {
  @override
  void initState() {
    super.initState();
    if (widget.errorMessage != null) return;
    // Not during build: loading changes the list being built.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onLoad();
    });
  }

  @override
  Widget build(BuildContext context) {
    final error = widget.errorMessage;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: error == null
          ? const Center(child: AppLoadingIndicator())
          : AppErrorView(message: error, onRetry: widget.onLoad),
    );
  }
}
