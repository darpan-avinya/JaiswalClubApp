/// Paths of the .NET API (docs/Mobile-API-Guide.md). Sign-in endpoints live
/// under `/mobile/v1`, everything else under `/api/v1`.
abstract final class ApiEndpoints {
  // Authentication
  static const String sendOtp = '/mobile/v1/auth/send-otp';
  static const String verifyOtp = '/mobile/v1/auth/verify-otp';
  static const String login = '/mobile/v1/auth/login';
  static const String whoAmI = '/mobile/v1/auth/whoami';
  static const String logout = '/mobile/v1/auth/logout';

  // Public content
  static const String home = '/api/v1/home';

  // Not in the API yet: the temporary member dashboard uses it.
  static const String dashboardSummary = '/api/v1/dashboard/summary';
}
