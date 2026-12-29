// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Jaiswal Club';

  @override
  String get chooseLanguage => 'Choose your language';

  @override
  String get continueLabel => 'Continue';

  @override
  String get navHome => 'Home';

  @override
  String get navNotices => 'Notices';

  @override
  String get navGallery => 'Gallery';

  @override
  String get navEvents => 'Events';

  @override
  String get navLogin => 'Login';

  @override
  String get navMatrimony => 'Matrimony';

  @override
  String get navMenu => 'Menu';

  @override
  String get moduleHome => 'Home';

  @override
  String get modulePublic => 'Information';

  @override
  String get moduleAuth => 'Login and Profile';

  @override
  String get moduleMembership => 'Membership';

  @override
  String get moduleDirectory => 'Directory';

  @override
  String get moduleNotifications => 'Notifications';

  @override
  String get moduleDonation => 'Donation';

  @override
  String get moduleReports => 'Reports';

  @override
  String get moduleFeedback => 'Feedback';

  @override
  String get moduleBenefits => 'Member Benefits';

  @override
  String get moduleCampaigns => 'Campaigns';

  @override
  String get moduleSettings => 'Settings';

  @override
  String get comingSoon => 'This screen is not built yet.';

  @override
  String get logout => 'Logout';

  @override
  String get language => 'Language';

  @override
  String get profile => 'Profile';

  @override
  String welcomeTo(String name) {
    return 'Welcome to $name';
  }

  @override
  String get signInToContinue => 'Sign in to continue';

  @override
  String get loadingDashboard => 'Loading…';

  @override
  String welcomeUser(String name) {
    return 'Welcome, $name';
  }

  @override
  String get totalMembers => 'Total Members';

  @override
  String get activePrograms => 'Active Programs';

  @override
  String get pendingRequests => 'Pending Requests';

  @override
  String get retry => 'Retry';

  @override
  String get errorNetwork =>
      'No internet connection. Please check your network.';

  @override
  String get errorSession => 'Session expired. Please sign in again.';

  @override
  String get errorStorage => 'Could not read saved data.';

  @override
  String get errorInvalid => 'Invalid details. Please check and try again.';

  @override
  String get errorServer => 'Something went wrong. Please try again.';

  @override
  String get screenNoticesDetail => 'Notice Detail';

  @override
  String get screenEventsFilter => 'Event Filter';

  @override
  String get screenEventsDetail => 'Event Detail';

  @override
  String get screenEventsPhotos => 'Event Photos / Videos';

  @override
  String get screenRegister => 'Registration';

  @override
  String get screenProfile => 'Profile View';

  @override
  String get screenProfileEdit => 'Edit Profile';

  @override
  String get screenSettings => 'Settings';

  @override
  String get screenMembershipPlans => 'Membership Plans';

  @override
  String get screenNonMemberFee => 'Non-member Fee';

  @override
  String get screenMembershipPay => 'Payment Summary';

  @override
  String get screenMembershipResult => 'Payment Result';

  @override
  String get screenMembershipStatus => 'Membership Status & Receipt';

  @override
  String get screenNonMemberAccess => 'Non-member Access';

  @override
  String get screenMatrimonyMine => 'My Biodata List';

  @override
  String get screenMatrimonyBiodata => 'Add / Edit Biodata';

  @override
  String get screenMatrimonyStatus => 'Biodata Status';

  @override
  String get screenMatrimonyFilter => 'Search Filter';

  @override
  String get screenMatrimonyResults => 'Search Results';

  @override
  String get screenMatrimonyDetail => 'Biodata Detail';

  @override
  String get screenMatrimonyShortlist => 'Shortlist';

  @override
  String get screenMyEventsRsvp => 'RSVP';

  @override
  String get screenMyEventsFeedback => 'Event Feedback';

  @override
  String get screenMyEventsWeek => 'My RSVPs / Weekly Strip';

  @override
  String get screenDirectoryOfficer => 'Member Profile';

  @override
  String get screenDirectorySearch => 'Directory Search';

  @override
  String get screenNotifications => 'Notification List';

  @override
  String get screenNotificationsDetail => 'Notification Detail / Urgent Popup';

  @override
  String get screenDonation => 'Donation Home';

  @override
  String get screenDonationPay => 'Donation Payment';

  @override
  String get screenDonationReceipt => 'Receipt';

  @override
  String get screenDonationHistory => 'Donation History';

  @override
  String get screenReports => 'Report Dashboard';

  @override
  String get screenReportsDetail => 'Report Filter / Detail';

  @override
  String get screenFeedback => 'Feedback Form';

  @override
  String get screenFeedbackMine => 'My Feedback';

  @override
  String get screenBenefitsDetail => 'Benefit Detail';

  @override
  String get screenCampaigns => 'Campaign List';

  @override
  String get screenCampaignsDetail => 'Campaign Detail';

  @override
  String get screenCampaignsDonate => 'Donate';

  @override
  String get screenCampaignsDonors => 'Donor List';

  @override
  String get screenCampaignsUpdates => 'Campaign Updates';

  @override
  String get mobileNumber => 'Mobile number';

  @override
  String get invalidMobile => 'Enter a valid 10 digit mobile number';

  @override
  String get sendOtp => 'Send OTP';

  @override
  String get enterOtp => 'Enter 4 digit OTP';

  @override
  String get invalidOtp => 'Enter the 4 digit OTP';

  @override
  String otpSentTo(String mobile) {
    return 'OTP sent to $mobile';
  }

  @override
  String get verifyOtp => 'Verify';

  @override
  String get resendOtp => 'Resend OTP';

  @override
  String resendIn(int seconds) {
    return 'Resend OTP in $seconds s';
  }

  @override
  String get changeNumber => 'Change number';

  @override
  String get screenSettingsDeleteAccount => 'Delete Account';

  @override
  String get developedBy => 'Developed by';

  @override
  String get updateTitle => 'Update required';

  @override
  String get updateMessage =>
      'Please update the app to the latest version to continue.';

  @override
  String get languageNameGu => 'Gujarati';

  @override
  String get languageNameHi => 'Hindi';

  @override
  String get languageNameEn => 'English';

  @override
  String get becomeMember => 'Become a Member / Login';

  @override
  String get tileTrustee => 'Trustee Message';

  @override
  String get tileOfficeBearers => 'Office Bearers';

  @override
  String get tileVideos => 'Videos';

  @override
  String get tileContact => 'Contact Us';

  @override
  String get latestNotice => 'Latest Notice';

  @override
  String get errorNotRegistered => 'This mobile number is not registered.';

  @override
  String get errorOtpInvalid => 'The OTP is wrong or has expired.';

  @override
  String get errorOtpUnavailable =>
      'OTP cannot be sent right now. Please try later.';

  @override
  String get errorTooMany => 'Too many attempts. Please try again later.';

  @override
  String get errorForbidden =>
      'You do not have access. Please contact the office.';

  @override
  String get errorNotFound => 'This item is no longer available.';

  @override
  String get errorConflict => 'This phone or email is already in use.';

  @override
  String get errorFileInvalid => 'This file type is not allowed.';

  @override
  String get errorFileTooLarge => 'The file is larger than 10 MB.';

  @override
  String get errorReferCode => 'The refer code does not exist.';

  @override
  String get errorPhoneNotVerified => 'Please verify your mobile number again.';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get pressBackToExit => 'Press back again to exit';

  @override
  String get logoutConfirmMessage => 'Are you sure you want to logout?';

  @override
  String get motto => 'Unity · Equality · Culture';

  @override
  String get enterMobileTitle => 'Enter mobile number';

  @override
  String get otpOnWhatsApp => 'We will send a 4 digit OTP on WhatsApp';

  @override
  String get continueAsGuest => 'Continue as Guest';

  @override
  String get enterOtpTitle => 'Enter OTP';

  @override
  String otpAlsoEmail(String email) {
    return 'Also sent to $email';
  }

  @override
  String get back => 'Back';

  @override
  String get firstName => 'First name';

  @override
  String get surname => 'Surname';

  @override
  String get email => 'Email';

  @override
  String get dateOfBirth => 'Date of birth';

  @override
  String get gender => 'Gender';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get genderOther => 'Other';

  @override
  String get stateLabel => 'State';

  @override
  String get cityLabel => 'City';

  @override
  String get address => 'Address';

  @override
  String get education => 'Education';

  @override
  String get profession => 'Profession';

  @override
  String get hidePhone => 'Hide my phone number';

  @override
  String get register => 'Register';

  @override
  String get save => 'Save';

  @override
  String get requiredField => 'Required';

  @override
  String get fillRequired => 'Please fill in the required fields.';

  @override
  String get invalidEmail => 'Enter a valid email';

  @override
  String get select => 'Select';

  @override
  String get selectStateFirst => 'Select a state first';

  @override
  String get noOptions => 'No options available yet';

  @override
  String get addPhoto => 'Add photo';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get photoNotPicked => 'Could not open the photo.';

  @override
  String get registrationDone =>
      'Registration complete. Waiting for admin approval.';

  @override
  String get profileSaved => 'Profile saved';

  @override
  String get photoFailed =>
      'Details saved, but the photo could not be uploaded.';

  @override
  String get groupLabel => 'Group';

  @override
  String get groupWomen => 'Women';

  @override
  String get groupYouth => 'Youth';

  @override
  String get groupElder => 'Elder';

  @override
  String get statusPending => 'Waiting for approval';

  @override
  String get statusActive => 'Approved member';

  @override
  String get membershipReceipt => 'Membership & Receipt';

  @override
  String get phoneHidden => 'Hidden from others';

  @override
  String developedByName(String name) {
    return 'Developed by $name';
  }

  @override
  String get takePhoto => 'Take a photo';

  @override
  String get chooseFromGallery => 'Choose from gallery';

  @override
  String get permissionNeeded => 'Permission needed';

  @override
  String get cameraDenied =>
      'Camera access is off. To take a photo, allow Camera for Jaiswal Club in your phone Settings, or choose a photo from the gallery.';

  @override
  String get photosDenied =>
      'Photo access is off. Allow Photos for Jaiswal Club in your phone Settings.';

  @override
  String get search => 'Search';

  @override
  String get noMatches => 'No matches found';

  @override
  String get pendingMessage =>
      'Your registration is complete, but the admin has not approved it yet. Member features open after approval.';

  @override
  String get checkAgain => 'Check again';

  @override
  String get stillPending => 'Not approved yet. Please try again later.';

  @override
  String get noNotices => 'No notices yet.';

  @override
  String get noTrusteeMessage => 'No message yet.';

  @override
  String get noOfficeBearers => 'No office bearers to show yet.';

  @override
  String get noAlbums => 'No albums yet.';

  @override
  String get noPhotos => 'No photos yet.';

  @override
  String get noVideos => 'No videos yet.';

  @override
  String get noContact => 'Contact details are not available yet.';

  @override
  String get tapToOpen => 'Tap to open';

  @override
  String get filterAll => 'All';

  @override
  String get levelNational => 'National';

  @override
  String get loginForPhone => 'Login for phone';

  @override
  String get call => 'Call';

  @override
  String get photoViewerHint =>
      'Tap a photo for full screen. Swipe and pinch to zoom.';

  @override
  String get opensInYouTube => 'Opens in YouTube';

  @override
  String get officeAddress => 'Office address';

  @override
  String get phone => 'Phone';

  @override
  String get officeHours => 'Office hours';

  @override
  String get facebook => 'Facebook';

  @override
  String get instagram => 'Instagram';

  @override
  String get youtube => 'YouTube';

  @override
  String get whatsApp => 'WhatsApp';

  @override
  String photoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '1 photo',
    );
    return '$_temp0';
  }

  @override
  String get attachment => 'Attachment';

  @override
  String get cannotOpen => 'Could not open this.';

  @override
  String get viewAll => 'View all';

  @override
  String get readMore => 'Read more';

  @override
  String get opensInVimeo => 'Opens in Vimeo';

  @override
  String get opensInBrowser => 'Opens in browser';

  @override
  String get openMap => 'Open map';

  @override
  String get developerName => 'Anant Jaiswal';

  @override
  String get deleteAccountQuestion => 'Delete your account?';

  @override
  String get deleteAccountWarning =>
      'Your profile, photo, email and uploaded files will be permanently removed, and every phone will be signed out. This cannot be undone.';

  @override
  String get deleteAccountRecords =>
      'The club can still see your name and mobile number. Payment and donation records may be kept where the law requires it.';

  @override
  String get deleteAccountFinal =>
      'Your account will be deleted now. This cannot be undone.';

  @override
  String get deletePermanently => 'Delete';

  @override
  String get accountDeleted => 'Your account has been deleted.';

  @override
  String get noMembershipDetails => 'Membership details are not available yet.';

  @override
  String get becomeMemberTitle => 'Become a Member';

  @override
  String get memberBenefitsLine => 'Directory, events, matrimony and more';

  @override
  String get lifetimeMembership => 'Lifetime Membership';

  @override
  String get allMemberFeatures => 'All member features';

  @override
  String get choosePlan => 'Choose';

  @override
  String get alreadyMember => 'You are already a member.';

  @override
  String get paymentWaitingNote =>
      'Your payment is waiting for the office to confirm it.';

  @override
  String get paymentsClosed =>
      'Membership payments are not being accepted right now.';

  @override
  String get planLabel => 'Plan';

  @override
  String get nameLabel => 'Name';

  @override
  String get totalLabel => 'Total';

  @override
  String payStepOne(String amount) {
    return '1. Pay $amount to this UPI ID';
  }

  @override
  String get upiIdLabel => 'UPI ID';

  @override
  String get copy => 'Copy';

  @override
  String get upiCopied => 'UPI ID copied.';

  @override
  String get payStepTwo => '2. Enter the payment details';

  @override
  String get methodUpi => 'UPI';

  @override
  String get methodCard => 'Card';

  @override
  String get methodNetBanking => 'Net Banking';

  @override
  String get transactionNumber => 'Transaction number';

  @override
  String get transactionRequired => 'Enter the transaction number';

  @override
  String get submitPayment => 'Submit';

  @override
  String get officeConfirmsNote =>
      'Your membership starts after the office confirms the money has arrived.';

  @override
  String get paymentSentTitle => 'Payment details sent';

  @override
  String get viewStatus => 'View status';

  @override
  String get goHome => 'Go to Home';

  @override
  String get lifetimeMember => 'Lifetime Member';

  @override
  String get notMemberYet => 'You are not a member yet';

  @override
  String get paymentWaiting => 'Waiting for confirmation';

  @override
  String get paymentConfirmed => 'Confirmed';

  @override
  String get paymentNotReceived => 'Payment not received';

  @override
  String get receiptNumber => 'Receipt no.';

  @override
  String get amountLabel => 'Amount';

  @override
  String get paidByLabel => 'Paid by';

  @override
  String get dateLabel => 'Date';

  @override
  String get statusLabel => 'Status';

  @override
  String get viewProfile => 'View profile';

  @override
  String get privacy => 'Privacy';

  @override
  String get pushNotifications => 'Push notifications';

  @override
  String get notAvailableYet => 'Not available yet';

  @override
  String get thisWeek => 'This Week';

  @override
  String get tileBenefits => 'Benefits';

  @override
  String get noBenefits => 'No benefits yet.';

  @override
  String get discount => 'Discount';

  @override
  String get validTill => 'Valid till';

  @override
  String get directorySearchHint => 'Name, city or post';

  @override
  String get noCities => 'No cities to show yet.';

  @override
  String get nothingFound => 'Nothing found.';

  @override
  String get searchCity => 'Search city';

  @override
  String get clearSearch => 'Clear';

  @override
  String get searchOfficers => 'Search office bearers';

  @override
  String get areaLabel => 'Area';

  @override
  String get allIndia => 'All India';

  @override
  String get teamLeaders => 'Leaders';

  @override
  String get teamEventsFinance => 'Events & Finance';

  @override
  String get homeGreeting => 'Jai Shree Krishna 🙏';

  @override
  String get welcomeGuest => 'Welcome, Guest';

  @override
  String get eventsThisWeek => 'Events this week';

  @override
  String get sampleEventCareer => 'Youth Career Meet';

  @override
  String get sampleEventWedding => 'Samuh Vivah Committee';

  @override
  String get sampleEventWomen => 'Mahila Milan';

  @override
  String get sampleCitySurat => 'Surat';

  @override
  String get sampleCityAhmedabad => 'Ahmedabad';

  @override
  String get sampleCityVadodara => 'Vadodara';

  @override
  String get sampleGroupYouth => 'Youth';

  @override
  String get sampleGroupCommittee => 'Committee';

  @override
  String get sampleGroupWomen => 'Women';

  @override
  String get matrimonySubtitle => 'Find a match';

  @override
  String get eventsSubtitle => 'See what is coming up';

  @override
  String get matrimonyHeroTitle => 'Find the right match';

  @override
  String get matrimonyHeroSubtitle => 'Within our own community';

  @override
  String get searchBiodata => 'Search Biodata';

  @override
  String get searchBiodataHint => 'City, age, education, income';

  @override
  String get myChildrenBiodata => 'My Children\'s Biodata';

  @override
  String biodataAdded(int count) {
    return '$count added';
  }

  @override
  String biodataSaved(int count) {
    return '$count saved';
  }

  @override
  String get myStatus => 'My status';

  @override
  String ageAndCity(int age, String city) {
    return '$age yrs · $city';
  }

  @override
  String get biodataApproved => 'Approved';

  @override
  String get biodataPending => 'Pending';

  @override
  String get sampleDaughterName => 'Riya Jaiswal';

  @override
  String get sampleSonName => 'Karan Jaiswal';

  @override
  String get upcomingEvents => 'Upcoming';

  @override
  String get previousEvents => 'Previous';

  @override
  String get noEvents => 'No events.';

  @override
  String get menuCommunity => 'Community';

  @override
  String get menuUpdates => 'Updates';

  @override
  String get menuSupport => 'Support';

  @override
  String get menuAccount => 'My account';
}
