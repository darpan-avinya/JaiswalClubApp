/// Centralized API endpoint definitions.
abstract final class ApiEndpoints {
  // Authentication
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String profile = '/auth/me';

  // Dashboard
  static const String dashboardSummary = '/dashboard/summary';
}
