/// Paths of the .NET API (docs/Mobile-API-Guide.md). Sign-in endpoints live
/// under `/mobile/v1`, everything else under `/api/v1`.
abstract final class ApiEndpoints {
  // Authentication
  static const String sendOtp = '/mobile/v1/auth/send-otp';
  static const String register = '/mobile/v1/auth/register';
  static const String verifyOtp = '/mobile/v1/auth/verify-otp';
  static const String refresh = '/mobile/v1/auth/refresh';
  static const String whoAmI = '/mobile/v1/auth/whoami';
  static const String logout = '/mobile/v1/auth/logout';
  static const String language = '/mobile/v1/auth/language';
  static const String deleteAccount = '/mobile/v1/auth/delete-account';

  // Public content
  static const String home = '/api/v1/home';
  static const String notices = '/api/v1/notices';
  static const String trusteeMessages = '/api/v1/trustee-messages';
  static const String albums = '/api/v1/gallery-albums';
  static const String videos = '/api/v1/videos';
  static const String officeBearers = '/api/v1/office-bearers';
  static const String officeBearerCities = '/api/v1/office-bearers/cities';
  static const String contact = '/api/v1/contact-info';

  /// Needs the token of an approved member.
  static const String benefits = '/api/v1/benefits';

  // Member profile and the lists of its form
  static const String myProfile = '/api/v1/members/me';
  static const String myPhoto = '/api/v1/members/me/photo';
  static const String states = '/api/v1/states';
  static const String cities = '/api/v1/cities';
  static const String educations = '/api/v1/educations';
  static const String professions = '/api/v1/professions';
  static const String wings = '/api/v1/wings';

  // Not in the API yet: the temporary member dashboard uses it.
  static const String dashboardSummary = '/api/v1/dashboard/summary';
}
