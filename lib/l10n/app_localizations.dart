import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('gu'),
    Locale('hi'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Jaiswal Club'**
  String get appName;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get chooseLanguage;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navNotices.
  ///
  /// In en, this message translates to:
  /// **'Notices'**
  String get navNotices;

  /// No description provided for @navGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get navGallery;

  /// No description provided for @navEvents.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get navEvents;

  /// No description provided for @navLogin.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get navLogin;

  /// No description provided for @navMatrimony.
  ///
  /// In en, this message translates to:
  /// **'Matrimony'**
  String get navMatrimony;

  /// No description provided for @navMenu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get navMenu;

  /// No description provided for @moduleHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get moduleHome;

  /// No description provided for @modulePublic.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get modulePublic;

  /// No description provided for @moduleAuth.
  ///
  /// In en, this message translates to:
  /// **'Login and Profile'**
  String get moduleAuth;

  /// No description provided for @moduleMembership.
  ///
  /// In en, this message translates to:
  /// **'Membership'**
  String get moduleMembership;

  /// No description provided for @moduleDirectory.
  ///
  /// In en, this message translates to:
  /// **'Directory'**
  String get moduleDirectory;

  /// No description provided for @moduleNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get moduleNotifications;

  /// No description provided for @moduleDonation.
  ///
  /// In en, this message translates to:
  /// **'Donation'**
  String get moduleDonation;

  /// No description provided for @moduleReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get moduleReports;

  /// No description provided for @moduleFeedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get moduleFeedback;

  /// No description provided for @moduleBenefits.
  ///
  /// In en, this message translates to:
  /// **'Member Benefits'**
  String get moduleBenefits;

  /// No description provided for @moduleCampaigns.
  ///
  /// In en, this message translates to:
  /// **'Campaigns'**
  String get moduleCampaigns;

  /// No description provided for @moduleSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get moduleSettings;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'This screen is not built yet.'**
  String get comingSoon;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @welcomeTo.
  ///
  /// In en, this message translates to:
  /// **'Welcome to {name}'**
  String welcomeTo(String name);

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get signInToContinue;

  /// No description provided for @loadingDashboard.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loadingDashboard;

  /// No description provided for @welcomeUser.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}'**
  String welcomeUser(String name);

  /// No description provided for @totalMembers.
  ///
  /// In en, this message translates to:
  /// **'Total Members'**
  String get totalMembers;

  /// No description provided for @activePrograms.
  ///
  /// In en, this message translates to:
  /// **'Active Programs'**
  String get activePrograms;

  /// No description provided for @pendingRequests.
  ///
  /// In en, this message translates to:
  /// **'Pending Requests'**
  String get pendingRequests;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Please check your network.'**
  String get errorNetwork;

  /// No description provided for @errorSession.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Please sign in again.'**
  String get errorSession;

  /// No description provided for @errorStorage.
  ///
  /// In en, this message translates to:
  /// **'Could not read saved data.'**
  String get errorStorage;

  /// No description provided for @errorInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid details. Please check and try again.'**
  String get errorInvalid;

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorServer;

  /// No description provided for @screenNoticesDetail.
  ///
  /// In en, this message translates to:
  /// **'Notice Detail'**
  String get screenNoticesDetail;

  /// No description provided for @screenEventsFilter.
  ///
  /// In en, this message translates to:
  /// **'Event Filter'**
  String get screenEventsFilter;

  /// No description provided for @screenEventsDetail.
  ///
  /// In en, this message translates to:
  /// **'Event Detail'**
  String get screenEventsDetail;

  /// No description provided for @screenEventsPhotos.
  ///
  /// In en, this message translates to:
  /// **'Event Photos / Videos'**
  String get screenEventsPhotos;

  /// No description provided for @screenRegister.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get screenRegister;

  /// No description provided for @screenProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile View'**
  String get screenProfile;

  /// No description provided for @screenProfileEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get screenProfileEdit;

  /// No description provided for @screenSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get screenSettings;

  /// No description provided for @screenMembershipPlans.
  ///
  /// In en, this message translates to:
  /// **'Membership Plans'**
  String get screenMembershipPlans;

  /// No description provided for @screenNonMemberFee.
  ///
  /// In en, this message translates to:
  /// **'Non-member Fee'**
  String get screenNonMemberFee;

  /// No description provided for @screenMembershipPay.
  ///
  /// In en, this message translates to:
  /// **'Payment Summary'**
  String get screenMembershipPay;

  /// No description provided for @screenMembershipResult.
  ///
  /// In en, this message translates to:
  /// **'Payment Result'**
  String get screenMembershipResult;

  /// No description provided for @screenMembershipStatus.
  ///
  /// In en, this message translates to:
  /// **'Membership Status & Receipt'**
  String get screenMembershipStatus;

  /// No description provided for @screenNonMemberAccess.
  ///
  /// In en, this message translates to:
  /// **'Non-member Access'**
  String get screenNonMemberAccess;

  /// No description provided for @screenMatrimonyMine.
  ///
  /// In en, this message translates to:
  /// **'My Biodata List'**
  String get screenMatrimonyMine;

  /// No description provided for @screenMatrimonyBiodata.
  ///
  /// In en, this message translates to:
  /// **'Add / Edit Biodata'**
  String get screenMatrimonyBiodata;

  /// No description provided for @screenMatrimonyStatus.
  ///
  /// In en, this message translates to:
  /// **'Biodata Status'**
  String get screenMatrimonyStatus;

  /// No description provided for @screenMatrimonyFilter.
  ///
  /// In en, this message translates to:
  /// **'Search Filter'**
  String get screenMatrimonyFilter;

  /// No description provided for @screenMatrimonyResults.
  ///
  /// In en, this message translates to:
  /// **'Search Results'**
  String get screenMatrimonyResults;

  /// No description provided for @screenMatrimonyDetail.
  ///
  /// In en, this message translates to:
  /// **'Biodata Detail'**
  String get screenMatrimonyDetail;

  /// No description provided for @screenMatrimonyShortlist.
  ///
  /// In en, this message translates to:
  /// **'Shortlist'**
  String get screenMatrimonyShortlist;

  /// No description provided for @screenMyEventsRsvp.
  ///
  /// In en, this message translates to:
  /// **'RSVP'**
  String get screenMyEventsRsvp;

  /// No description provided for @screenMyEventsFeedback.
  ///
  /// In en, this message translates to:
  /// **'Event Feedback'**
  String get screenMyEventsFeedback;

  /// No description provided for @screenMyEventsWeek.
  ///
  /// In en, this message translates to:
  /// **'My RSVPs / Weekly Strip'**
  String get screenMyEventsWeek;

  /// No description provided for @screenDirectoryOfficer.
  ///
  /// In en, this message translates to:
  /// **'Member Profile'**
  String get screenDirectoryOfficer;

  /// No description provided for @screenDirectorySearch.
  ///
  /// In en, this message translates to:
  /// **'Directory Search'**
  String get screenDirectorySearch;

  /// No description provided for @screenNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notification List'**
  String get screenNotifications;

  /// No description provided for @screenNotificationsDetail.
  ///
  /// In en, this message translates to:
  /// **'Notification Detail / Urgent Popup'**
  String get screenNotificationsDetail;

  /// No description provided for @screenDonation.
  ///
  /// In en, this message translates to:
  /// **'Donation Home'**
  String get screenDonation;

  /// No description provided for @screenDonationPay.
  ///
  /// In en, this message translates to:
  /// **'Donation Payment'**
  String get screenDonationPay;

  /// No description provided for @screenDonationReceipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get screenDonationReceipt;

  /// No description provided for @screenDonationHistory.
  ///
  /// In en, this message translates to:
  /// **'Donation History'**
  String get screenDonationHistory;

  /// No description provided for @screenReports.
  ///
  /// In en, this message translates to:
  /// **'Report Dashboard'**
  String get screenReports;

  /// No description provided for @screenReportsDetail.
  ///
  /// In en, this message translates to:
  /// **'Report Filter / Detail'**
  String get screenReportsDetail;

  /// No description provided for @screenFeedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback Form'**
  String get screenFeedback;

  /// No description provided for @screenFeedbackMine.
  ///
  /// In en, this message translates to:
  /// **'My Feedback'**
  String get screenFeedbackMine;

  /// No description provided for @screenBenefitsDetail.
  ///
  /// In en, this message translates to:
  /// **'Benefit Detail'**
  String get screenBenefitsDetail;

  /// No description provided for @screenCampaigns.
  ///
  /// In en, this message translates to:
  /// **'Campaign List'**
  String get screenCampaigns;

  /// No description provided for @screenCampaignsDetail.
  ///
  /// In en, this message translates to:
  /// **'Campaign Detail'**
  String get screenCampaignsDetail;

  /// No description provided for @screenCampaignsDonate.
  ///
  /// In en, this message translates to:
  /// **'Donate'**
  String get screenCampaignsDonate;

  /// No description provided for @screenCampaignsDonors.
  ///
  /// In en, this message translates to:
  /// **'Donor List'**
  String get screenCampaignsDonors;

  /// No description provided for @screenCampaignsUpdates.
  ///
  /// In en, this message translates to:
  /// **'Campaign Updates'**
  String get screenCampaignsUpdates;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get mobileNumber;

  /// No description provided for @invalidMobile.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid 10 digit mobile number'**
  String get invalidMobile;

  /// No description provided for @sendOtp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get sendOtp;

  /// No description provided for @enterOtp.
  ///
  /// In en, this message translates to:
  /// **'Enter 4 digit OTP'**
  String get enterOtp;

  /// No description provided for @invalidOtp.
  ///
  /// In en, this message translates to:
  /// **'Enter the 4 digit OTP'**
  String get invalidOtp;

  /// No description provided for @otpSentTo.
  ///
  /// In en, this message translates to:
  /// **'OTP sent to {mobile}'**
  String otpSentTo(String mobile);

  /// No description provided for @verifyOtp.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verifyOtp;

  /// No description provided for @resendOtp.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get resendOtp;

  /// No description provided for @resendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP in {seconds} s'**
  String resendIn(int seconds);

  /// No description provided for @changeNumber.
  ///
  /// In en, this message translates to:
  /// **'Change number'**
  String get changeNumber;

  /// No description provided for @screenSettingsDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get screenSettingsDeleteAccount;

  /// No description provided for @developedBy.
  ///
  /// In en, this message translates to:
  /// **'Developed by'**
  String get developedBy;

  /// No description provided for @updateTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateTitle;

  /// No description provided for @updateMessage.
  ///
  /// In en, this message translates to:
  /// **'Please update the app to the latest version to continue.'**
  String get updateMessage;

  /// No description provided for @languageNameGu.
  ///
  /// In en, this message translates to:
  /// **'Gujarati'**
  String get languageNameGu;

  /// No description provided for @languageNameHi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get languageNameHi;

  /// No description provided for @languageNameEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageNameEn;

  /// No description provided for @becomeMember.
  ///
  /// In en, this message translates to:
  /// **'Become a Member / Login'**
  String get becomeMember;

  /// No description provided for @tileTrustee.
  ///
  /// In en, this message translates to:
  /// **'Trustee Message'**
  String get tileTrustee;

  /// No description provided for @tileOfficeBearers.
  ///
  /// In en, this message translates to:
  /// **'Office Bearers'**
  String get tileOfficeBearers;

  /// No description provided for @tileVideos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get tileVideos;

  /// No description provided for @tileContact.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get tileContact;

  /// No description provided for @latestNotice.
  ///
  /// In en, this message translates to:
  /// **'Latest Notice'**
  String get latestNotice;

  /// No description provided for @errorNotRegistered.
  ///
  /// In en, this message translates to:
  /// **'This mobile number is not registered.'**
  String get errorNotRegistered;

  /// No description provided for @errorOtpInvalid.
  ///
  /// In en, this message translates to:
  /// **'The OTP is wrong or has expired.'**
  String get errorOtpInvalid;

  /// No description provided for @errorOtpUnavailable.
  ///
  /// In en, this message translates to:
  /// **'OTP cannot be sent right now. Please try later.'**
  String get errorOtpUnavailable;

  /// No description provided for @errorTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please try again later.'**
  String get errorTooMany;

  /// No description provided for @errorForbidden.
  ///
  /// In en, this message translates to:
  /// **'You do not have access. Please contact the office.'**
  String get errorForbidden;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'This item is no longer available.'**
  String get errorNotFound;

  /// No description provided for @errorConflict.
  ///
  /// In en, this message translates to:
  /// **'This phone or email is already in use.'**
  String get errorConflict;

  /// No description provided for @errorFileInvalid.
  ///
  /// In en, this message translates to:
  /// **'This file type is not allowed.'**
  String get errorFileInvalid;

  /// No description provided for @errorFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The file is larger than 10 MB.'**
  String get errorFileTooLarge;

  /// No description provided for @errorReferCode.
  ///
  /// In en, this message translates to:
  /// **'The refer code does not exist.'**
  String get errorReferCode;

  /// No description provided for @errorPhoneNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Please verify your mobile number again.'**
  String get errorPhoneNotVerified;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @pressBackToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get pressBackToExit;

  /// No description provided for @logoutConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirmMessage;

  /// No description provided for @motto.
  ///
  /// In en, this message translates to:
  /// **'Unity · Equality · Culture'**
  String get motto;

  /// No description provided for @enterMobileTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter mobile number'**
  String get enterMobileTitle;

  /// No description provided for @otpOnWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'We will send a 4 digit OTP on WhatsApp'**
  String get otpOnWhatsApp;

  /// No description provided for @continueAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue as Guest'**
  String get continueAsGuest;

  /// No description provided for @enterOtpTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP'**
  String get enterOtpTitle;

  /// No description provided for @otpAlsoEmail.
  ///
  /// In en, this message translates to:
  /// **'Also sent to {email}'**
  String otpAlsoEmail(String email);

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get firstName;

  /// No description provided for @surname.
  ///
  /// In en, this message translates to:
  /// **'Surname'**
  String get surname;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirth;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @genderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get genderFemale;

  /// No description provided for @genderOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get genderOther;

  /// No description provided for @stateLabel.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get stateLabel;

  /// No description provided for @cityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get cityLabel;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @education.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get education;

  /// No description provided for @profession.
  ///
  /// In en, this message translates to:
  /// **'Profession'**
  String get profession;

  /// No description provided for @hidePhone.
  ///
  /// In en, this message translates to:
  /// **'Hide my phone number'**
  String get hidePhone;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get requiredField;

  /// No description provided for @fillRequired.
  ///
  /// In en, this message translates to:
  /// **'Please fill in the required fields.'**
  String get fillRequired;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get invalidEmail;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @selectStateFirst.
  ///
  /// In en, this message translates to:
  /// **'Select a state first'**
  String get selectStateFirst;

  /// No description provided for @noOptions.
  ///
  /// In en, this message translates to:
  /// **'No options available yet'**
  String get noOptions;

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get addPhoto;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhoto;

  /// No description provided for @photoNotPicked.
  ///
  /// In en, this message translates to:
  /// **'Could not open the photo.'**
  String get photoNotPicked;

  /// No description provided for @registrationDone.
  ///
  /// In en, this message translates to:
  /// **'Registration complete. Waiting for admin approval.'**
  String get registrationDone;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved'**
  String get profileSaved;

  /// No description provided for @photoFailed.
  ///
  /// In en, this message translates to:
  /// **'Details saved, but the photo could not be uploaded.'**
  String get photoFailed;

  /// No description provided for @groupLabel.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get groupLabel;

  /// No description provided for @groupWomen.
  ///
  /// In en, this message translates to:
  /// **'Women'**
  String get groupWomen;

  /// No description provided for @groupYouth.
  ///
  /// In en, this message translates to:
  /// **'Youth'**
  String get groupYouth;

  /// No description provided for @groupElder.
  ///
  /// In en, this message translates to:
  /// **'Elder'**
  String get groupElder;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for approval'**
  String get statusPending;

  /// No description provided for @statusActive.
  ///
  /// In en, this message translates to:
  /// **'Approved member'**
  String get statusActive;

  /// No description provided for @membershipReceipt.
  ///
  /// In en, this message translates to:
  /// **'Membership & Receipt'**
  String get membershipReceipt;

  /// No description provided for @phoneHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden from others'**
  String get phoneHidden;

  /// No description provided for @developedByName.
  ///
  /// In en, this message translates to:
  /// **'Developed by {name}'**
  String developedByName(String name);

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get takePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get chooseFromGallery;

  /// No description provided for @permissionNeeded.
  ///
  /// In en, this message translates to:
  /// **'Permission needed'**
  String get permissionNeeded;

  /// No description provided for @cameraDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera access is off. To take a photo, allow Camera for Jaiswal Club in your phone Settings, or choose a photo from the gallery.'**
  String get cameraDenied;

  /// No description provided for @photosDenied.
  ///
  /// In en, this message translates to:
  /// **'Photo access is off. Allow Photos for Jaiswal Club in your phone Settings.'**
  String get photosDenied;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @noMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches found'**
  String get noMatches;

  /// No description provided for @pendingMessage.
  ///
  /// In en, this message translates to:
  /// **'Your registration is complete, but the admin has not approved it yet. Member features open after approval.'**
  String get pendingMessage;

  /// No description provided for @checkAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get checkAgain;

  /// No description provided for @stillPending.
  ///
  /// In en, this message translates to:
  /// **'Not approved yet. Please try again later.'**
  String get stillPending;

  /// No description provided for @noNotices.
  ///
  /// In en, this message translates to:
  /// **'No notices yet.'**
  String get noNotices;

  /// No description provided for @noTrusteeMessage.
  ///
  /// In en, this message translates to:
  /// **'No message yet.'**
  String get noTrusteeMessage;

  /// No description provided for @noOfficeBearers.
  ///
  /// In en, this message translates to:
  /// **'No office bearers to show yet.'**
  String get noOfficeBearers;

  /// No description provided for @noAlbums.
  ///
  /// In en, this message translates to:
  /// **'No albums yet.'**
  String get noAlbums;

  /// No description provided for @noPhotos.
  ///
  /// In en, this message translates to:
  /// **'No photos yet.'**
  String get noPhotos;

  /// No description provided for @noVideos.
  ///
  /// In en, this message translates to:
  /// **'No videos yet.'**
  String get noVideos;

  /// No description provided for @noContact.
  ///
  /// In en, this message translates to:
  /// **'Contact details are not available yet.'**
  String get noContact;

  /// No description provided for @tapToOpen.
  ///
  /// In en, this message translates to:
  /// **'Tap to open'**
  String get tapToOpen;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @levelNational.
  ///
  /// In en, this message translates to:
  /// **'National'**
  String get levelNational;

  /// No description provided for @loginForPhone.
  ///
  /// In en, this message translates to:
  /// **'Login for phone'**
  String get loginForPhone;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @photoViewerHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a photo for full screen. Swipe and pinch to zoom.'**
  String get photoViewerHint;

  /// No description provided for @opensInYouTube.
  ///
  /// In en, this message translates to:
  /// **'Opens in YouTube'**
  String get opensInYouTube;

  /// No description provided for @officeAddress.
  ///
  /// In en, this message translates to:
  /// **'Office address'**
  String get officeAddress;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @officeHours.
  ///
  /// In en, this message translates to:
  /// **'Office hours'**
  String get officeHours;

  /// No description provided for @facebook.
  ///
  /// In en, this message translates to:
  /// **'Facebook'**
  String get facebook;

  /// No description provided for @instagram.
  ///
  /// In en, this message translates to:
  /// **'Instagram'**
  String get instagram;

  /// No description provided for @youtube.
  ///
  /// In en, this message translates to:
  /// **'YouTube'**
  String get youtube;

  /// No description provided for @whatsApp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsApp;

  /// No description provided for @photoCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo} other{{count} photos}}'**
  String photoCount(int count);

  /// No description provided for @attachment.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get attachment;

  /// No description provided for @cannotOpen.
  ///
  /// In en, this message translates to:
  /// **'Could not open this.'**
  String get cannotOpen;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @readMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get readMore;

  /// No description provided for @opensInVimeo.
  ///
  /// In en, this message translates to:
  /// **'Opens in Vimeo'**
  String get opensInVimeo;

  /// No description provided for @opensInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Opens in browser'**
  String get opensInBrowser;

  /// No description provided for @openMap.
  ///
  /// In en, this message translates to:
  /// **'Open map'**
  String get openMap;

  /// No description provided for @developerName.
  ///
  /// In en, this message translates to:
  /// **'Anant Jaiswal'**
  String get developerName;

  /// No description provided for @deleteAccountQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountQuestion;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In en, this message translates to:
  /// **'Your profile, photo, email and uploaded files will be permanently removed, and every phone will be signed out. This cannot be undone.'**
  String get deleteAccountWarning;

  /// No description provided for @deleteAccountRecords.
  ///
  /// In en, this message translates to:
  /// **'The club can still see your name and mobile number. Payment and donation records may be kept where the law requires it.'**
  String get deleteAccountRecords;

  /// No description provided for @deleteAccountFinal.
  ///
  /// In en, this message translates to:
  /// **'Your account will be deleted now. This cannot be undone.'**
  String get deleteAccountFinal;

  /// No description provided for @deletePermanently.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deletePermanently;

  /// No description provided for @accountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted.'**
  String get accountDeleted;

  /// No description provided for @noMembershipDetails.
  ///
  /// In en, this message translates to:
  /// **'Membership details are not available yet.'**
  String get noMembershipDetails;

  /// No description provided for @becomeMemberTitle.
  ///
  /// In en, this message translates to:
  /// **'Become a Member'**
  String get becomeMemberTitle;

  /// No description provided for @memberBenefitsLine.
  ///
  /// In en, this message translates to:
  /// **'Directory, events, matrimony and more'**
  String get memberBenefitsLine;

  /// No description provided for @lifetimeMembership.
  ///
  /// In en, this message translates to:
  /// **'Lifetime Membership'**
  String get lifetimeMembership;

  /// No description provided for @allMemberFeatures.
  ///
  /// In en, this message translates to:
  /// **'All member features'**
  String get allMemberFeatures;

  /// No description provided for @choosePlan.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get choosePlan;

  /// No description provided for @alreadyMember.
  ///
  /// In en, this message translates to:
  /// **'You are already a member.'**
  String get alreadyMember;

  /// No description provided for @paymentWaitingNote.
  ///
  /// In en, this message translates to:
  /// **'Your payment is waiting for the office to confirm it.'**
  String get paymentWaitingNote;

  /// No description provided for @paymentsClosed.
  ///
  /// In en, this message translates to:
  /// **'Membership payments are not being accepted right now.'**
  String get paymentsClosed;

  /// No description provided for @planLabel.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get planLabel;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameLabel;

  /// No description provided for @totalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get totalLabel;

  /// No description provided for @payStepOne.
  ///
  /// In en, this message translates to:
  /// **'1. Pay {amount} to this UPI ID'**
  String payStepOne(String amount);

  /// No description provided for @upiIdLabel.
  ///
  /// In en, this message translates to:
  /// **'UPI ID'**
  String get upiIdLabel;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @upiCopied.
  ///
  /// In en, this message translates to:
  /// **'UPI ID copied.'**
  String get upiCopied;

  /// No description provided for @payStepTwo.
  ///
  /// In en, this message translates to:
  /// **'2. Enter the payment details'**
  String get payStepTwo;

  /// No description provided for @methodUpi.
  ///
  /// In en, this message translates to:
  /// **'UPI'**
  String get methodUpi;

  /// No description provided for @methodCard.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get methodCard;

  /// No description provided for @methodNetBanking.
  ///
  /// In en, this message translates to:
  /// **'Net Banking'**
  String get methodNetBanking;

  /// No description provided for @transactionNumber.
  ///
  /// In en, this message translates to:
  /// **'Transaction number'**
  String get transactionNumber;

  /// No description provided for @transactionRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the transaction number'**
  String get transactionRequired;

  /// No description provided for @submitPayment.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submitPayment;

  /// No description provided for @officeConfirmsNote.
  ///
  /// In en, this message translates to:
  /// **'Your membership starts after the office confirms the money has arrived.'**
  String get officeConfirmsNote;

  /// No description provided for @paymentSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment details sent'**
  String get paymentSentTitle;

  /// No description provided for @viewStatus.
  ///
  /// In en, this message translates to:
  /// **'View status'**
  String get viewStatus;

  /// No description provided for @goHome.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get goHome;

  /// No description provided for @lifetimeMember.
  ///
  /// In en, this message translates to:
  /// **'Lifetime Member'**
  String get lifetimeMember;

  /// No description provided for @notMemberYet.
  ///
  /// In en, this message translates to:
  /// **'You are not a member yet'**
  String get notMemberYet;

  /// No description provided for @paymentWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for confirmation'**
  String get paymentWaiting;

  /// No description provided for @paymentConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get paymentConfirmed;

  /// No description provided for @paymentNotReceived.
  ///
  /// In en, this message translates to:
  /// **'Payment not received'**
  String get paymentNotReceived;

  /// No description provided for @receiptNumber.
  ///
  /// In en, this message translates to:
  /// **'Receipt no.'**
  String get receiptNumber;

  /// No description provided for @amountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountLabel;

  /// No description provided for @paidByLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid by'**
  String get paidByLabel;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @statusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusLabel;

  /// No description provided for @viewProfile.
  ///
  /// In en, this message translates to:
  /// **'View profile'**
  String get viewProfile;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @pushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get pushNotifications;

  /// No description provided for @notAvailableYet.
  ///
  /// In en, this message translates to:
  /// **'Not available yet'**
  String get notAvailableYet;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get thisWeek;

  /// No description provided for @tileBenefits.
  ///
  /// In en, this message translates to:
  /// **'Benefits'**
  String get tileBenefits;

  /// No description provided for @noBenefits.
  ///
  /// In en, this message translates to:
  /// **'No benefits yet.'**
  String get noBenefits;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @validTill.
  ///
  /// In en, this message translates to:
  /// **'Valid till'**
  String get validTill;

  /// No description provided for @directorySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Name, city or post'**
  String get directorySearchHint;

  /// No description provided for @noCities.
  ///
  /// In en, this message translates to:
  /// **'No cities to show yet.'**
  String get noCities;

  /// No description provided for @nothingFound.
  ///
  /// In en, this message translates to:
  /// **'Nothing found.'**
  String get nothingFound;

  /// No description provided for @searchCity.
  ///
  /// In en, this message translates to:
  /// **'Search city'**
  String get searchCity;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearSearch;

  /// No description provided for @searchOfficers.
  ///
  /// In en, this message translates to:
  /// **'Search office bearers'**
  String get searchOfficers;

  /// No description provided for @areaLabel.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get areaLabel;

  /// No description provided for @allIndia.
  ///
  /// In en, this message translates to:
  /// **'All India'**
  String get allIndia;

  /// No description provided for @teamLeaders.
  ///
  /// In en, this message translates to:
  /// **'Leaders'**
  String get teamLeaders;

  /// No description provided for @teamEventsFinance.
  ///
  /// In en, this message translates to:
  /// **'Events & Finance'**
  String get teamEventsFinance;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Jai Shree Krishna 🙏'**
  String get homeGreeting;

  /// No description provided for @welcomeGuest.
  ///
  /// In en, this message translates to:
  /// **'Welcome, Guest'**
  String get welcomeGuest;

  /// No description provided for @eventsThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Events this week'**
  String get eventsThisWeek;

  /// No description provided for @sampleEventCareer.
  ///
  /// In en, this message translates to:
  /// **'Youth Career Meet'**
  String get sampleEventCareer;

  /// No description provided for @sampleEventWedding.
  ///
  /// In en, this message translates to:
  /// **'Samuh Vivah Committee'**
  String get sampleEventWedding;

  /// No description provided for @sampleEventWomen.
  ///
  /// In en, this message translates to:
  /// **'Mahila Milan'**
  String get sampleEventWomen;

  /// No description provided for @sampleCitySurat.
  ///
  /// In en, this message translates to:
  /// **'Surat'**
  String get sampleCitySurat;

  /// No description provided for @sampleCityAhmedabad.
  ///
  /// In en, this message translates to:
  /// **'Ahmedabad'**
  String get sampleCityAhmedabad;

  /// No description provided for @sampleCityVadodara.
  ///
  /// In en, this message translates to:
  /// **'Vadodara'**
  String get sampleCityVadodara;

  /// No description provided for @sampleGroupYouth.
  ///
  /// In en, this message translates to:
  /// **'Youth'**
  String get sampleGroupYouth;

  /// No description provided for @sampleGroupCommittee.
  ///
  /// In en, this message translates to:
  /// **'Committee'**
  String get sampleGroupCommittee;

  /// No description provided for @sampleGroupWomen.
  ///
  /// In en, this message translates to:
  /// **'Women'**
  String get sampleGroupWomen;

  /// No description provided for @matrimonySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find a match'**
  String get matrimonySubtitle;

  /// No description provided for @eventsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See what is coming up'**
  String get eventsSubtitle;

  /// No description provided for @matrimonyHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Find the right match'**
  String get matrimonyHeroTitle;

  /// No description provided for @matrimonyHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Within our own community'**
  String get matrimonyHeroSubtitle;

  /// No description provided for @searchBiodata.
  ///
  /// In en, this message translates to:
  /// **'Search Biodata'**
  String get searchBiodata;

  /// No description provided for @searchBiodataHint.
  ///
  /// In en, this message translates to:
  /// **'City, age, education, income'**
  String get searchBiodataHint;

  /// No description provided for @myChildrenBiodata.
  ///
  /// In en, this message translates to:
  /// **'My Children\'s Biodata'**
  String get myChildrenBiodata;

  /// No description provided for @biodataAdded.
  ///
  /// In en, this message translates to:
  /// **'{count} added'**
  String biodataAdded(int count);

  /// No description provided for @biodataSaved.
  ///
  /// In en, this message translates to:
  /// **'{count} saved'**
  String biodataSaved(int count);

  /// No description provided for @myStatus.
  ///
  /// In en, this message translates to:
  /// **'My status'**
  String get myStatus;

  /// No description provided for @ageAndCity.
  ///
  /// In en, this message translates to:
  /// **'{age} yrs · {city}'**
  String ageAndCity(int age, String city);

  /// No description provided for @biodataApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get biodataApproved;

  /// No description provided for @biodataPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get biodataPending;

  /// No description provided for @sampleDaughterName.
  ///
  /// In en, this message translates to:
  /// **'Riya Jaiswal'**
  String get sampleDaughterName;

  /// No description provided for @sampleSonName.
  ///
  /// In en, this message translates to:
  /// **'Karan Jaiswal'**
  String get sampleSonName;

  /// No description provided for @upcomingEvents.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcomingEvents;

  /// No description provided for @previousEvents.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previousEvents;

  /// No description provided for @noEvents.
  ///
  /// In en, this message translates to:
  /// **'No events.'**
  String get noEvents;

  /// No description provided for @menuCommunity.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get menuCommunity;

  /// No description provided for @menuUpdates.
  ///
  /// In en, this message translates to:
  /// **'Updates'**
  String get menuUpdates;

  /// No description provided for @menuSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get menuSupport;

  /// No description provided for @menuAccount.
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get menuAccount;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'gu', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
