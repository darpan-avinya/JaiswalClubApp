/// Oldest app version still accepted. Will come from Firebase Remote Config.
abstract class VersionDataSource {
  Future<String?> getMinimumVersion();
}

class VersionMockDataSource implements VersionDataSource {
  @override
  Future<String?> getMinimumVersion() async => '1.0.0';
}
