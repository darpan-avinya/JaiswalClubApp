bool _on(Uri uri, String domain) =>
    uri.host == domain || uri.host.endsWith('.$domain');

/// The video id in a YouTube link, or null for any other link.
String? youTubeId(Uri uri) {
  final parts = uri.pathSegments;
  final String? id;
  if (_on(uri, 'youtu.be')) {
    id = parts.firstOrNull;
  } else if (!_on(uri, 'youtube.com')) {
    id = null;
  } else if (parts.length > 1 &&
      const {'shorts', 'embed', 'live'}.contains(parts.first)) {
    id = parts[1];
  } else {
    id = uri.queryParameters['v'];
  }
  return id != null && RegExp(r'^[\w-]+$').hasMatch(id) ? id : null;
}

bool isVimeo(Uri uri) => _on(uri, 'vimeo.com');
