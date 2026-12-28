import 'package:material_ui/material_ui.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_shimmer.dart';

/// A still Google map of [query]. A tap is handed to [onTap] (the maps app),
/// so the map never fights with scrolling the screen.
class MapPreview extends StatefulWidget {
  const MapPreview({super.key, required this.query, required this.onTap});

  final String query;
  final VoidCallback onTap;

  @override
  State<MapPreview> createState() => _MapPreviewState();
}

class _MapPreviewState extends State<MapPreview> {
  WebViewController? _controller;
  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final address = Uri.https('maps.google.com', '/maps', {
      'q': widget.query,
      'z': '15',
      'hl': Localizations.localeOf(context).languageCode,
      'output': 'embed',
    }).toString().replaceAll('&', '&amp;');
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) setState(() => _loaded = true);
          },
        ),
      )
      // Google serves this map only inside a frame.
      ..loadHtmlString(
        '<meta name="viewport" content="width=device-width,initial-scale=1">'
        '<body style="margin:0"><iframe src="$address" '
        'style="border:0;width:100vw;height:100vh"></iframe></body>',
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        height: 180,
        child: Stack(
          fit: StackFit.expand,
          children: [
            IgnorePointer(child: WebViewWidget(controller: _controller!)),
            if (!_loaded) const AppShimmer(),
            Material(
              type: MaterialType.transparency,
              child: InkWell(onTap: widget.onTap),
            ),
            Positioned(
              right: 8,
              bottom: 8,
              child: IgnorePointer(
                child: Chip(
                  avatar: Icon(
                    Icons.open_in_new,
                    color: theme.colorScheme.primary,
                  ),
                  label: Text(AppLocalizations.of(context).openMap),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
