import '../../../core/constants/app_constants.dart';
import 'version_data_source.dart';

/// Decides whether the installed app is too old to be used.
abstract class VersionRepository {
  Future<bool> isUpdateRequired();
}

class VersionRepositoryImpl implements VersionRepository {
  const VersionRepositoryImpl({
    required this._dataSource,
    required this._currentVersion,
  });

  final VersionDataSource _dataSource;
  final String _currentVersion;

  @override
  Future<bool> isUpdateRequired() async {
    try {
      final minimum = await _dataSource.getMinimumVersion().timeout(
        AppConstants.versionCheckTimeout,
      );
      return minimum != null && isOlder(_currentVersion, minimum);
    } on Exception {
      // A failed check (offline, server down) must never lock the user out.
      return false;
    }
  }

  /// Compares dotted versions number by number, so 1.9 is older than 1.10.
  static bool isOlder(String current, String minimum) {
    List<int> parts(String v) => [
      for (final p in v.split('.')) int.tryParse(p) ?? 0,
    ];
    final a = parts(current);
    final b = parts(minimum);
    for (var i = 0; i < b.length; i++) {
      final mine = i < a.length ? a[i] : 0;
      if (mine != b[i]) return mine < b[i];
    }
    return false;
  }
}
