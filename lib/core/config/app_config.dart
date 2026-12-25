/// Build-time switches.
abstract final class AppConfig {
  /// Mock data is used until the .NET API is ready. Turn off with
  /// `flutter run --dart-define=USE_MOCK=false --dart-define=API_BASE_URL=...`
  static const bool useMockData = bool.fromEnvironment(
    'USE_MOCK',
    defaultValue: true,
  );
}
