/// Centralized route paths.
abstract final class RouteNames {
  static const String splash = '/';
  static const String language = '/language';
  static const String login = '/login';

  // Guest tabs
  static const String guestHome = '/guest';
  static const String guestNotices = '/notices';
  static const String guestGallery = '/gallery';
  static const String guestEvents = '/events';

  // Member tabs
  static const String memberHome = '/home';
  static const String matrimony = '/matrimony';
  static const String memberEvents = '/my-events';
  static const String menu = '/menu';

  // The guest tabs' screens, opened from the member menu.
  static const String memberNotices = '/menu/notices';
  static const String memberGallery = '/menu/gallery';
  static const String register = '/register';
  static const String myProfile = '/profile';
  static const String editProfile = '/profile/edit';
  static const String membershipStatus = '/membership/status';
  static const String membershipPlans = '/membership/plans';
  static const String membershipPay = '/membership/pay';
  static const String membershipResult = '/membership/result';
}
