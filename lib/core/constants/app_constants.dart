/// Application-wide constants for configuration, timeouts, and storage keys.
abstract final class AppConstants {
  static const String appName = 'Jaiswal Club';

  // Network configuration
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.com/api/v1',
  );
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // Secure storage keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';

  // Local storage (SharedPreferences) keys
  static const String themeModeKey = 'theme_mode';
  static const String userProfileKey = 'user_profile';
}
