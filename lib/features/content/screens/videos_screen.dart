import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_image.dart';
import '../models/content_models.dart';
import '../repository/video_links.dart';
import '../widgets/content_format.dart';
import '../widgets/paged_content_view.dart';

class VideosScreen extends StatelessWidget {
  const VideosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.tileVideos)),
      body: PagedContentView<Video>(
        load: (repository, page) => repository.getVideos(page),
        emptyMessage: l10n.noVideos,
        emptyIcon: Icons.play_circle_outline,
        builder: (context, videos, _) {
          final theme = Theme.of(context);
          return [
            for (final video in videos)
              Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => openLink(context, video.url),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            AppImage(
                              url: video.thumbnailUrl,
                              icon: Icons.play_circle_fill,
                              height: 180,
                            ),
                            if (video.thumbnailUrl != null)
                              CircleAvatar(
                                radius: 26,
                                backgroundColor: theme.colorScheme.scrim
                                    .withValues(alpha: 0.6),
                                foregroundColor: theme.colorScheme.onPrimary,
                                child: const Icon(Icons.play_arrow, size: 32),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(video.title, style: theme.textTheme.titleMedium),
                        Text(
                          _opensIn(l10n, video.url),
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ];
        },
      ),
    );
  }
}

String _opensIn(AppLocalizations l10n, String url) {
  final uri = Uri.tryParse(url);
  if (uri == null) return l10n.opensInBrowser;
  if (youTubeId(uri) != null) return l10n.opensInYouTube;
  return isVimeo(uri) ? l10n.opensInVimeo : l10n.opensInBrowser;
}
