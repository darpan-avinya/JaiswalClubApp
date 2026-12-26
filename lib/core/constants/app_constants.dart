/// Application-wide constants for configuration, timeouts, and storage keys.
abstract final class AppConstants {
  static const String appName = 'Jaiswal Club';

  // Network configuration
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    // UAT server. Pass API_BASE_URL for production.
    defaultValue: 'https://uatapijaiswalclub.avinyasoftware.com',
  );
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // Shown on splash, contact, menu and settings. Names are data, not UI text.
  static const String developerName = 'Anant Jaiswal';
  static const String developerPhone = '+91 97142 52707';
  static const String developerWebsite = 'www.avinyasoftware.com';

  static const Duration splashMinDuration = Duration(seconds: 3);
  static const Duration versionCheckTimeout = Duration(seconds: 5);
  static const Duration bannerInterval = Duration(seconds: 5);

  static const int otpLength = 4;
  static const int mobileLength = 10;
  static const int otpResendSeconds = 60; // API allows one per 60 s

  // Secure storage keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String deviceIdKey = 'device_id';

  // Local storage (SharedPreferences) keys
  static const String themeModeKey = 'theme_mode';
  static const String localeKey = 'locale';
  static const String userProfileKey = 'user_profile';
}
