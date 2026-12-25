import '../access/access.dart';
import '../../l10n/app_localizations.dart';

/// A screen that is routed but not built yet. When a module is built, move its
/// entry to a real `GoRoute` in `app_router.dart`.
class PendingScreen {
  const PendingScreen(this.path, this.name, this.module, this.access);

  final String path;

  final String Function(AppLocalizations) name;
  final String Function(AppLocalizations) module;
  final Access access;
}

final List<PendingScreen> pendingScreens = [
  PendingScreen(
    '/notices/detail',
    (l) => l.screenNoticesDetail,
    (l) => l.modulePublic,
    Access.public,
  ),
  PendingScreen(
    '/trustee',
    (l) => l.screenTrustee,
    (l) => l.modulePublic,
    Access.public,
  ),
  PendingScreen(
    '/office-bearers',
    (l) => l.screenOfficeBearers,
    (l) => l.modulePublic,
    Access.public,
  ),
  PendingScreen(
    '/gallery/photos',
    (l) => l.screenGalleryPhotos,
    (l) => l.modulePublic,
    Access.public,
  ),
  PendingScreen(
    '/videos',
    (l) => l.screenVideos,
    (l) => l.modulePublic,
    Access.public,
  ),
  PendingScreen(
    '/contact',
    (l) => l.screenContact,
    (l) => l.modulePublic,
    Access.public,
  ),
  PendingScreen(
    '/events/filter',
    (l) => l.screenEventsFilter,
    (l) => l.navEvents,
    Access.public,
  ),
  PendingScreen(
    '/events/detail',
    (l) => l.screenEventsDetail,
    (l) => l.navEvents,
    Access.public,
  ),
  PendingScreen(
    '/events/photos',
    (l) => l.screenEventsPhotos,
    (l) => l.navEvents,
    Access.public,
  ),
  PendingScreen(
    '/register',
    (l) => l.screenRegister,
    (l) => l.moduleAuth,
    Access.public,
  ),
  PendingScreen(
    '/profile',
    (l) => l.screenProfile,
    (l) => l.moduleAuth,
    Access.matrimony,
  ),
  PendingScreen(
    '/profile/edit',
    (l) => l.screenProfileEdit,
    (l) => l.moduleAuth,
    Access.matrimony,
  ),
  PendingScreen(
    '/settings',
    (l) => l.screenSettings,
    (l) => l.moduleAuth,
    Access.matrimony,
  ),
  PendingScreen(
    '/settings/delete-account',
    (l) => l.screenSettingsDeleteAccount,
    (l) => l.moduleSettings,
    Access.matrimony,
  ),
  PendingScreen(
    '/membership/plans',
    (l) => l.screenMembershipPlans,
    (l) => l.moduleMembership,
    Access.public,
  ),
  PendingScreen(
    '/non-member/fee',
    (l) => l.screenNonMemberFee,
    (l) => l.moduleMembership,
    Access.public,
  ),
  PendingScreen(
    '/membership/pay',
    (l) => l.screenMembershipPay,
    (l) => l.moduleMembership,
    Access.matrimony,
  ),
  PendingScreen(
    '/membership/result',
    (l) => l.screenMembershipResult,
    (l) => l.moduleMembership,
    Access.matrimony,
  ),
  PendingScreen(
    '/membership/status',
    (l) => l.screenMembershipStatus,
    (l) => l.moduleMembership,
    Access.matrimony,
  ),
  PendingScreen(
    '/non-member/access',
    (l) => l.screenNonMemberAccess,
    (l) => l.moduleMembership,
    Access.matrimony,
  ),
  PendingScreen(
    '/matrimony/mine',
    (l) => l.screenMatrimonyMine,
    (l) => l.navMatrimony,
    Access.matrimony,
  ),
  PendingScreen(
    '/matrimony/biodata',
    (l) => l.screenMatrimonyBiodata,
    (l) => l.navMatrimony,
    Access.matrimony,
  ),
  PendingScreen(
    '/matrimony/status',
    (l) => l.screenMatrimonyStatus,
    (l) => l.navMatrimony,
    Access.matrimony,
  ),
  PendingScreen(
    '/matrimony/filter',
    (l) => l.screenMatrimonyFilter,
    (l) => l.navMatrimony,
    Access.matrimony,
  ),
  PendingScreen(
    '/matrimony/results',
    (l) => l.screenMatrimonyResults,
    (l) => l.navMatrimony,
    Access.matrimony,
  ),
  PendingScreen(
    '/matrimony/detail',
    (l) => l.screenMatrimonyDetail,
    (l) => l.navMatrimony,
    Access.matrimony,
  ),
  PendingScreen(
    '/matrimony/shortlist',
    (l) => l.screenMatrimonyShortlist,
    (l) => l.navMatrimony,
    Access.matrimony,
  ),
  PendingScreen(
    '/my-events/rsvp',
    (l) => l.screenMyEventsRsvp,
    (l) => l.navEvents,
    Access.member,
  ),
  PendingScreen(
    '/my-events/feedback',
    (l) => l.screenMyEventsFeedback,
    (l) => l.navEvents,
    Access.member,
  ),
  PendingScreen(
    '/my-events/week',
    (l) => l.screenMyEventsWeek,
    (l) => l.navEvents,
    Access.member,
  ),
  PendingScreen(
    '/directory',
    (l) => l.screenDirectory,
    (l) => l.moduleDirectory,
    Access.member,
  ),
  PendingScreen(
    '/directory/city',
    (l) => l.screenDirectoryCity,
    (l) => l.moduleDirectory,
    Access.member,
  ),
  PendingScreen(
    '/directory/officer',
    (l) => l.screenDirectoryOfficer,
    (l) => l.moduleDirectory,
    Access.member,
  ),
  PendingScreen(
    '/directory/search',
    (l) => l.screenDirectorySearch,
    (l) => l.moduleDirectory,
    Access.member,
  ),
  PendingScreen(
    '/notifications',
    (l) => l.screenNotifications,
    (l) => l.moduleNotifications,
    Access.member,
  ),
  PendingScreen(
    '/notifications/detail',
    (l) => l.screenNotificationsDetail,
    (l) => l.moduleNotifications,
    Access.member,
  ),
  PendingScreen(
    '/donation',
    (l) => l.screenDonation,
    (l) => l.moduleDonation,
    Access.member,
  ),
  PendingScreen(
    '/donation/pay',
    (l) => l.screenDonationPay,
    (l) => l.moduleDonation,
    Access.member,
  ),
  PendingScreen(
    '/donation/receipt',
    (l) => l.screenDonationReceipt,
    (l) => l.moduleDonation,
    Access.member,
  ),
  PendingScreen(
    '/donation/history',
    (l) => l.screenDonationHistory,
    (l) => l.moduleDonation,
    Access.member,
  ),
  PendingScreen(
    '/reports',
    (l) => l.screenReports,
    (l) => l.moduleReports,
    Access.reports,
  ),
  PendingScreen(
    '/reports/detail',
    (l) => l.screenReportsDetail,
    (l) => l.moduleReports,
    Access.reports,
  ),
  PendingScreen(
    '/feedback',
    (l) => l.screenFeedback,
    (l) => l.moduleFeedback,
    Access.member,
  ),
  PendingScreen(
    '/feedback/mine',
    (l) => l.screenFeedbackMine,
    (l) => l.moduleFeedback,
    Access.member,
  ),
  PendingScreen(
    '/benefits',
    (l) => l.screenBenefits,
    (l) => l.moduleBenefits,
    Access.member,
  ),
  PendingScreen(
    '/benefits/detail',
    (l) => l.screenBenefitsDetail,
    (l) => l.moduleBenefits,
    Access.member,
  ),
  PendingScreen(
    '/campaigns',
    (l) => l.screenCampaigns,
    (l) => l.moduleCampaigns,
    Access.member,
  ),
  PendingScreen(
    '/campaigns/detail',
    (l) => l.screenCampaignsDetail,
    (l) => l.moduleCampaigns,
    Access.member,
  ),
  PendingScreen(
    '/campaigns/donate',
    (l) => l.screenCampaignsDonate,
    (l) => l.moduleCampaigns,
    Access.member,
  ),
  PendingScreen(
    '/campaigns/donors',
    (l) => l.screenCampaignsDonors,
    (l) => l.moduleCampaigns,
    Access.member,
  ),
  PendingScreen(
    '/campaigns/updates',
    (l) => l.screenCampaignsUpdates,
    (l) => l.moduleCampaigns,
    Access.member,
  ),
];
