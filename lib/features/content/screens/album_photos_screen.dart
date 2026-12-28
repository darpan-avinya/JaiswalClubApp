import 'package:material_ui/material_ui.dart';

import '../../../core/error/result.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_image.dart';
import '../../../shared/widgets/app_shimmer.dart';
import '../models/content_models.dart';
import '../widgets/content_view.dart';
import '../widgets/photo_viewer.dart';

class AlbumPhotosScreen extends StatelessWidget {
  const AlbumPhotosScreen({super.key, this.album});

  final Album? album;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final id = album?.id;
    return Scaffold(
      appBar: AppBar(title: Text(album?.title ?? l10n.navGallery)),
      body: ContentView<List<GalleryPhoto>>(
        load: (repository) async => id == null
            ? const Success(<GalleryPhoto>[])
            : await repository.getPhotos(id),
        isEmpty: (photos) => photos.isEmpty,
        emptyMessage: l10n.noPhotos,
        emptyIcon: Icons.photo_outlined,
        loading: GridView.count(
          padding: const EdgeInsets.all(16),
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          // As many boxes as the album says it has.
          children: List.filled(
            (album?.photoCount ?? 0).clamp(1, 15),
            const AppShimmer(
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
          ),
        ),
        builder: (context, photos) => [
          GridView.count(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              for (var i = 0; i < photos.length; i++)
                InkWell(
                  onTap: () => openPhotoViewer(context, photos, i),
                  child: AppImage(url: photos[i].url, radius: 10),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            l10n.photoViewerHint,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
