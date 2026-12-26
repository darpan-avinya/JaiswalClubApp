/// Oldest app version still accepted. Will come from Firebase Remote Config.
abstract class VersionDataSource {
  Future<String?> getMinimumVersion();
}

/// Accepts every version until Firebase Remote Config is set up.
class NoMinimumVersion implements VersionDataSource {
  @override
  Future<String?> getMinimumVersion() async => null;
}
