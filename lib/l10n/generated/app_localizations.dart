import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pt'),
  ];

  /// Application name.
  ///
  /// In en, this message translates to:
  /// **'ContaCarbo'**
  String get app_name;

  /// Greeting when there is no user name.
  ///
  /// In en, this message translates to:
  /// **'Hello!'**
  String get home_greeting;

  /// Greeting using the first name.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}!'**
  String home_greeting_with_name(String name);

  /// Main home heading.
  ///
  /// In en, this message translates to:
  /// **'Choose your meal'**
  String get home_choose_meal;

  /// Breakfast card label.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get meal_breakfast;

  /// Lunch card label.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get meal_lunch;

  /// Dinner card label.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get meal_dinner;

  /// Snack card label.
  ///
  /// In en, this message translates to:
  /// **'Snack'**
  String get meal_snack;

  /// Action for a configured meal.
  ///
  /// In en, this message translates to:
  /// **'Start counting'**
  String get meal_start_counting;

  /// Action for a meal with no calculation configured.
  ///
  /// In en, this message translates to:
  /// **'Configure calculation'**
  String get meal_configure_calculation;

  /// Authentication UI: auth welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to ContaCarbo'**
  String get auth_welcome;

  /// Authentication UI: auth login subtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your account to continue.'**
  String get auth_login_subtitle;

  /// Authentication UI: auth login.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get auth_login;

  /// Authentication UI: auth create account.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get auth_create_account;

  /// Authentication UI: auth no account.
  ///
  /// In en, this message translates to:
  /// **'New here?'**
  String get auth_no_account;

  /// Authentication UI: auth forgot password.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get auth_forgot_password;

  /// Authentication UI: auth profile heading.
  ///
  /// In en, this message translates to:
  /// **'Tell us about yourself'**
  String get auth_profile_heading;

  /// Authentication UI: auth register subtitle.
  ///
  /// In en, this message translates to:
  /// **'Fill in your details to set up your account.'**
  String get auth_register_subtitle;

  /// Authentication UI: auth recover account.
  ///
  /// In en, this message translates to:
  /// **'Recover account'**
  String get auth_recover_account;

  /// Authentication UI: auth recovery heading.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get auth_recovery_heading;

  /// Authentication UI: auth recovery subtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your account email to request access recovery.'**
  String get auth_recovery_subtitle;

  /// Authentication UI: auth send recovery.
  ///
  /// In en, this message translates to:
  /// **'Request recovery'**
  String get auth_send_recovery;

  /// Authentication UI: auth back to login.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get auth_back_to_login;

  /// Authentication UI: form name.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get form_name;

  /// Authentication UI: form name hint.
  ///
  /// In en, this message translates to:
  /// **'What is your name?'**
  String get form_name_hint;

  /// Authentication UI: form email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get form_email;

  /// Authentication UI: form email hint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get form_email_hint;

  /// Authentication UI: form password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get form_password;

  /// Authentication UI: form repeat password.
  ///
  /// In en, this message translates to:
  /// **'Repeat password'**
  String get form_repeat_password;

  /// Authentication UI: form password hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get form_password_hint;

  /// Authentication UI: form new password hint.
  ///
  /// In en, this message translates to:
  /// **'At least 6 characters'**
  String get form_new_password_hint;

  /// Authentication UI: form repeat password hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password again'**
  String get form_repeat_password_hint;

  /// Authentication UI: form birth date.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get form_birth_date;

  /// Authentication UI: form birth date hint.
  ///
  /// In en, this message translates to:
  /// **'Select your date of birth'**
  String get form_birth_date_hint;

  /// Authentication UI: form gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get form_gender;

  /// Authentication UI: form gender hint.
  ///
  /// In en, this message translates to:
  /// **'Select an option'**
  String get form_gender_hint;

  /// Authentication UI: gender female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get gender_female;

  /// Authentication UI: gender male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get gender_male;

  /// Authentication UI: gender non binary.
  ///
  /// In en, this message translates to:
  /// **'Non-binary'**
  String get gender_non_binary;

  /// Authentication UI: gender prefer not to say.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get gender_prefer_not_to_say;

  /// Authentication UI: form required.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get form_required;

  /// Authentication UI: form invalid email.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get form_invalid_email;

  /// Authentication UI: form password too short.
  ///
  /// In en, this message translates to:
  /// **'Use at least 6 characters.'**
  String get form_password_too_short;

  /// Authentication UI: form password mismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get form_password_mismatch;

  /// Authentication UI: form show password.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get form_show_password;

  /// Authentication UI: form hide password.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get form_hide_password;

  /// Authentication UI: form select date.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get form_select_date;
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
      <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
