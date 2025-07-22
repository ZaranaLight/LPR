import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en')
  ];

  /// No description provided for @seamlessRides.
  ///
  /// In en, this message translates to:
  /// **'Seamless Rides'**
  String get seamlessRides;

  /// No description provided for @smartPickupsSaferDropOffs.
  ///
  /// In en, this message translates to:
  /// **'Smart pick-ups, safer drop-offs, and real-time tracking for a smooth and secure journey.'**
  String get smartPickupsSaferDropOffs;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @enableYourLocation.
  ///
  /// In en, this message translates to:
  /// **'Enable Your Location'**
  String get enableYourLocation;

  /// No description provided for @allowLocationAccessToEnsure.
  ///
  /// In en, this message translates to:
  /// **'Allow location access to ensure accurate student pick-up, real-time tracking, and seamless navigation.'**
  String get allowLocationAccessToEnsure;

  /// No description provided for @useMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my Location'**
  String get useMyLocation;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back!'**
  String get welcomeBack;

  /// No description provided for @pleaseSignInYourAccountToStart.
  ///
  /// In en, this message translates to:
  /// **'Please sign-in your account to start'**
  String get pleaseSignInYourAccountToStart;

  /// No description provided for @userId.
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get userId;

  /// No description provided for @enterUserId.
  ///
  /// In en, this message translates to:
  /// **'Enter your ID'**
  String get enterUserId;

  /// No description provided for @endTrip.
  ///
  /// In en, this message translates to:
  /// **'End Trip'**
  String get endTrip;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password...'**
  String get enterYourPassword;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPassword;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @verification.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get verification;

  /// No description provided for @tripSummary.
  ///
  /// In en, this message translates to:
  /// **'Trip Summary'**
  String get tripSummary;

  /// No description provided for @enterTheVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code'**
  String get enterTheVerificationCode;

  /// No description provided for @ifYouDidNotReceiveCode.
  ///
  /// In en, this message translates to:
  /// **'If you did not receive a code,'**
  String get ifYouDidNotReceiveCode;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// No description provided for @otpIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Otp is required'**
  String get otpIsRequired;

  /// No description provided for @recoverKey.
  ///
  /// In en, this message translates to:
  /// **'Recover Key'**
  String get recoverKey;

  /// No description provided for @enterYourEmailAddressToSetPasswordAgain.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address to set password again'**
  String get enterYourEmailAddressToSetPasswordAgain;

  /// No description provided for @continueCap.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueCap;

  /// No description provided for @userIDISRequired.
  ///
  /// In en, this message translates to:
  /// **'User id is required'**
  String get userIDISRequired;

  /// No description provided for @passwordISRequired.
  ///
  /// In en, this message translates to:
  /// **'password is required'**
  String get passwordISRequired;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @resendCodeIn.
  ///
  /// In en, this message translates to:
  /// **'Resend code in'**
  String get resendCodeIn;

  /// No description provided for @resend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get resend;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @enterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter a new password'**
  String get enterNewPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @enterConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter Confirm password'**
  String get enterConfirmPassword;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @passwordValidation.
  ///
  /// In en, this message translates to:
  /// **'The password field must contain at least one uppercase and one lowercase letter, one symbol,one number'**
  String get passwordValidation;

  /// No description provided for @amTrip.
  ///
  /// In en, this message translates to:
  /// **'AM Trip'**
  String get amTrip;

  /// No description provided for @pmTrip.
  ///
  /// In en, this message translates to:
  /// **'PM Trip'**
  String get pmTrip;

  /// No description provided for @trips.
  ///
  /// In en, this message translates to:
  /// **'Trips'**
  String get trips;

  /// No description provided for @schedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get schedule;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @nextStop.
  ///
  /// In en, this message translates to:
  /// **'Next Stop'**
  String get nextStop;

  /// No description provided for @miles.
  ///
  /// In en, this message translates to:
  /// **'miles'**
  String get miles;

  /// No description provided for @pickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get pickup;

  /// No description provided for @pickup2.
  ///
  /// In en, this message translates to:
  /// **'Pick Up'**
  String get pickup2;

  /// No description provided for @startWaitingTime.
  ///
  /// In en, this message translates to:
  /// **'Start Waiting Time'**
  String get startWaitingTime;

  /// No description provided for @noShow.
  ///
  /// In en, this message translates to:
  /// **'No Show'**
  String get noShow;

  /// No description provided for @noShowRequested.
  ///
  /// In en, this message translates to:
  /// **'No Show Requested'**
  String get noShowRequested;

  /// No description provided for @pickedUp.
  ///
  /// In en, this message translates to:
  /// **'Picked Up'**
  String get pickedUp;

  /// No description provided for @droppedOff.
  ///
  /// In en, this message translates to:
  /// **'Dropped Off'**
  String get droppedOff;

  /// No description provided for @callTheDispatchTeamForNoShow.
  ///
  /// In en, this message translates to:
  /// **'Call the dispatch team for \'No Show\'. '**
  String get callTheDispatchTeamForNoShow;

  /// No description provided for @femaleDriverOnlyRequired.
  ///
  /// In en, this message translates to:
  /// **'Female Driver Only Required:'**
  String get femaleDriverOnlyRequired;

  /// No description provided for @safetyVestRequired.
  ///
  /// In en, this message translates to:
  /// **'Safety Vest Required:'**
  String get safetyVestRequired;

  /// No description provided for @maleDriverOnlyRequired.
  ///
  /// In en, this message translates to:
  /// **'Male Driver Only Required:'**
  String get maleDriverOnlyRequired;

  /// No description provided for @boosterSeatRequired.
  ///
  /// In en, this message translates to:
  /// **'Booster Seat Required:'**
  String get boosterSeatRequired;

  /// No description provided for @hardPartitionRequired.
  ///
  /// In en, this message translates to:
  /// **'Hard Partition Required:'**
  String get hardPartitionRequired;

  /// No description provided for @seatBelfGuardRequired.
  ///
  /// In en, this message translates to:
  /// **'Seat Belf Guard Required:'**
  String get seatBelfGuardRequired;

  /// No description provided for @handToHandTransferRequired.
  ///
  /// In en, this message translates to:
  /// **'Hand To Hand Transfer Required:'**
  String get handToHandTransferRequired;

  /// No description provided for @parentOrGuardianMustBePresentRequired.
  ///
  /// In en, this message translates to:
  /// **'Parent or Guardian Must Be Present Required:'**
  String get parentOrGuardianMustBePresentRequired;

  /// No description provided for @watchStudentEnterBuildingRequired.
  ///
  /// In en, this message translates to:
  /// **'Watch Student Enter Building Required:'**
  String get watchStudentEnterBuildingRequired;

  /// No description provided for @childLockRequired.
  ///
  /// In en, this message translates to:
  /// **'Child Lock Required:'**
  String get childLockRequired;

  /// No description provided for @specialInstructions.
  ///
  /// In en, this message translates to:
  /// **'Special Instructions'**
  String get specialInstructions;

  /// No description provided for @studentMustBeGivenToCaregiverUponArrivalToSchoolOrHome.
  ///
  /// In en, this message translates to:
  /// **'Student must be given to caregiver upon arrival to school or home.'**
  String get studentMustBeGivenToCaregiverUponArrivalToSchoolOrHome;

  /// No description provided for @makeSureChildLocksAreEngagedWhileTransportingStudentAtAllTimes.
  ///
  /// In en, this message translates to:
  /// **'Make sure child locks are engaged while transporting student at all times.'**
  String get makeSureChildLocksAreEngagedWhileTransportingStudentAtAllTimes;

  /// No description provided for @adultMustTakeStudentFromVehicleInThePM.
  ///
  /// In en, this message translates to:
  /// **'Adult must take student from vehicle in the pm.'**
  String get adultMustTakeStudentFromVehicleInThePM;

  /// No description provided for @scheduledTrips.
  ///
  /// In en, this message translates to:
  /// **'Scheduled Trips'**
  String get scheduledTrips;

  /// No description provided for @amTrips.
  ///
  /// In en, this message translates to:
  /// **'AM Trips'**
  String get amTrips;

  /// No description provided for @pmTrips.
  ///
  /// In en, this message translates to:
  /// **'PM Trips'**
  String get pmTrips;

  /// No description provided for @students.
  ///
  /// In en, this message translates to:
  /// **'Students'**
  String get students;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @tripsHistory.
  ///
  /// In en, this message translates to:
  /// **'Trips History'**
  String get tripsHistory;

  /// No description provided for @tripDetails.
  ///
  /// In en, this message translates to:
  /// **'Trip Details'**
  String get tripDetails;

  /// No description provided for @distance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get distance;

  /// No description provided for @tripType.
  ///
  /// In en, this message translates to:
  /// **'Trip Type'**
  String get tripType;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @myTrips.
  ///
  /// In en, this message translates to:
  /// **'My trips'**
  String get myTrips;

  /// No description provided for @mmddyy.
  ///
  /// In en, this message translates to:
  /// **'mm/dd/yy'**
  String get mmddyy;

  /// No description provided for @startTip.
  ///
  /// In en, this message translates to:
  /// **'Start Trip'**
  String get startTrip;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @dropOff.
  ///
  /// In en, this message translates to:
  /// **'Drop Off'**
  String get dropOff;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @accountSetting.
  ///
  /// In en, this message translates to:
  /// **'Account Settings'**
  String get accountSetting;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @verifyEmail.
  ///
  /// In en, this message translates to:
  /// **'Verify E-Mail'**
  String get verifyEmail;

  /// No description provided for @enterEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter E-Mail Address'**
  String get enterEmailAddress;

  /// No description provided for @pleaseEnterEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Please Enter E-Mail Address.'**
  String get pleaseEnterEmailAddress;

  /// No description provided for @pleaseEnterValidEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Valid E-Mail Address.'**
  String get pleaseEnterValidEmailAddress;

  /// No description provided for @verifyOTP.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP'**
  String get verifyOTP;

  /// No description provided for @enterOTP.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP'**
  String get enterOTP;

  /// No description provided for @pleaseEnterOTP.
  ///
  /// In en, this message translates to:
  /// **'Please Enter OTP.'**
  String get pleaseEnterOTP;

  /// No description provided for @pleaseEnterValidOTP.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Valid OTP.'**
  String get pleaseEnterValidOTP;

  /// No description provided for @pleaseEnterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please Enter New Password.'**
  String get pleaseEnterNewPassword;

  /// No description provided for @pleaseEnterValidNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Valid New Password.'**
  String get pleaseEnterValidNewPassword;

  /// No description provided for @pleaseEnterConfirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Confirm New Password.'**
  String get pleaseEnterConfirmNewPassword;

  /// No description provided for @newPasswordAndConfirmNewPasswordIsntMatching.
  ///
  /// In en, this message translates to:
  /// **'New Password And Confirm New Password Isn't Matching.'**
  String get newPasswordAndConfirmNewPasswordIsntMatching;

  /// No description provided for @legal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get legal;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUse;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logout;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @grossTotal.
  ///
  /// In en, this message translates to:
  /// **'Gross Total'**
  String get grossTotal;

  /// No description provided for @locationPermission.
  ///
  /// In en, this message translates to:
  /// **'Location Permission'**
  String get locationPermission;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// No description provided for @locationPermissionContent.
  ///
  /// In en, this message translates to:
  /// **'Location permission is required to access your current location. Please grant location permission to continue.'**
  String get locationPermissionContent;

  /// No description provided for @am.
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get am;

  /// No description provided for @estimatedArrivalAtSchool.
  ///
  /// In en, this message translates to:
  /// **'Estimated arrival at school'**
  String get estimatedArrivalAtSchool;

  /// No description provided for @userIdIsInvalid.
  ///
  /// In en, this message translates to:
  /// **'User ID is invalid'**
  String get userIdIsInvalid;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @youMustBeInGeofenceRadius.
  ///
  /// In en, this message translates to:
  /// **'You must be in Geofence Radius.'**
  String get youMustBeInGeofenceRadius;

  /// No description provided for @youShouldWaitForMoreMinutesBeforePick.
  ///
  /// In en, this message translates to:
  /// **'You should wait for more minutes before Pick Up.'**
  String get youShouldWaitForMoreMinutesBeforePick;

  /// No description provided for @allStudentsShouldBePickedUpFirst.
  ///
  /// In en, this message translates to:
  /// **'All students should be picked up first.'**
  String get allStudentsShouldBePickedUpFirst;

  /// No description provided for @pageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Page Not Found'**
  String get pageNotFound;

  /// No description provided for @estimatesArrivalAtSchool.
  ///
  /// In en, this message translates to:
  /// **'Estimated arrival at school: 8:45 AM'**
  String get estimatesArrivalAtSchool;

  /// No description provided for @dataNotFound.
  ///
  /// In en, this message translates to:
  /// **'No Data Found'**
  String get dataNotFound;

  /// No description provided for @startDestination.
  ///
  /// In en, this message translates to:
  /// **'Start Destination'**
  String get startDestination;

  /// No description provided for @finalDestination.
  ///
  /// In en, this message translates to:
  /// **'Final Destination'**
  String get finalDestination;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @somethingWentWrongPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Something Went Wrong! Please Try Again.'**
  String get somethingWentWrongPleaseTryAgain;

  /// No description provided for @markAsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark as Completed'**
  String get markAsCompleted;

  /// No description provided for @areYouSureYouWantToMarkThisAsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to mark this as completed'**
  String get areYouSureYouWantToMarkThisAsCompleted;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
