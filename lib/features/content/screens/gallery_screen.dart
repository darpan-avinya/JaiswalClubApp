import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_image.dart';
import '../../../shared/widgets/app_shimmer.dart';
import '../models/content_models.dart';
import '../widgets/paged_content_view.dart';

/// Albums, two to a row.
class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navGallery)),
      body: PagedContentView<Album>(
        load: (repository, page) => repository.getAlbums(page),
        emptyMessage: l10n.noAlbums,
        emptyIcon: Icons.photo_library_outlined,
        loading: const _GalleryPlaceholder(),
        builder: (context, albums, _) => [
          for (var i = 0; i < albums.length; i += 2)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _AlbumTile(album: albums[i])),
                  const SizedBox(width: 12),
                  Expanded(
                    child: i + 1 < albums.length
                        ? _AlbumTile(album: albums[i + 1])
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _AlbumTile extends StatelessWidget {
  const _AlbumTile({required this.album});

  final Album album;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => context.push('/gallery/photos', extra: album),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppImage(url: album.coverUrl, height: 130),
          const SizedBox(height: 6),
          Text(album.title, style: theme.textTheme.titleMedium),
          Text(
            AppLocalizations.of(context).photoCount(album.photoCount),
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

/// The shape of the album tiles while they load.
class _GalleryPlaceholder extends StatelessWidget {
  const _GalleryPlaceholder();

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(14));
    return GridView.count(
      padding: const EdgeInsets.all(16),
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 16,
      childAspectRatio: 0.95,
      children: List.filled(
        6,
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: AppShimmer(borderRadius: radius)),
            SizedBox(height: 8),
            AppShimmer(width: 100, height: 14, borderRadius: radius),
            SizedBox(height: 6),
            AppShimmer(width: 60, height: 10, borderRadius: radius),
          ],
        ),
      ),
    );
  }
}
