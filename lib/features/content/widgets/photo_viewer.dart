import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_image.dart';
import '../models/content_models.dart';

/// Full screen photos: swipe between them, pinch to zoom.
void openPhotoViewer(
  BuildContext context,
  List<GalleryPhoto> photos,
  int index,
) {
  Navigator.of(context, rootNavigator: true).push(
    MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (_) => _PhotoViewer(photos: photos, index: index),
    ),
  );
}

class _PhotoViewer extends StatefulWidget {
  const _PhotoViewer({required this.photos, required this.index});

  final List<GalleryPhoto> photos;
  final int index;

  @override
  State<_PhotoViewer> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends State<_PhotoViewer> {
  late final _pages = PageController(initialPage: widget.index);
  final _zoom = TransformationController();
  late int _index = widget.index;

  /// While zoomed in, dragging moves the photo instead of changing it.
  bool _zoomed = false;

  @override
  void dispose() {
    _pages.dispose();
    _zoom.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colors.scrim,
      appBar: AppBar(
        backgroundColor: colors.scrim,
        foregroundColor: colors.onPrimary,
        leading: const CloseButton(),
        title: Text('${_index + 1} / ${widget.photos.length}'),
      ),
      body: PageView.builder(
        controller: _pages,
        physics: _zoomed ? const NeverScrollableScrollPhysics() : null,
        itemCount: widget.photos.length,
        onPageChanged: (index) {
          _zoom.value = Matrix4.identity();
          setState(() => _index = index);
        },
        itemBuilder: (context, i) => InteractiveViewer(
          transformationController: i == _index ? _zoom : null,
          maxScale: 4,
          onInteractionEnd: (_) {
            final zoomed = _zoom.value.getMaxScaleOnAxis() > 1.01;
            if (zoomed != _zoomed) setState(() => _zoomed = zoomed);
          },
          child: Center(
            child: AspectRatio(
              aspectRatio: 1,
              child: AppImage(
                url: widget.photos[i].url,
                fit: BoxFit.contain,
                radius: 0,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
