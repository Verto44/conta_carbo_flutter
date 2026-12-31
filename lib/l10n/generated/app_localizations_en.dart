// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get app_name => 'ContaCarbo';

  @override
  String get home_greeting => 'Hello!';

  @override
  String home_greeting_with_name(String name) {
    return 'Hello, $name!';
  }

  @override
  String get home_choose_meal => 'Choose your meal';

  @override
  String get meal_breakfast => 'Breakfast';

  @override
  String get meal_lunch => 'Lunch';

  @override
  String get meal_dinner => 'Dinner';

  @override
  String get meal_snack => 'Snack';

  @override
  String get meal_start_counting => 'Start counting';

  @override
  String get meal_configure_calculation => 'Configure calculation';

  @override
  String get auth_welcome => 'Welcome to ContaCarbo';

  @override
  String get auth_login_subtitle => 'Sign in to your account to continue.';

  @override
  String get auth_login => 'Sign in';

  @override
  String get auth_create_account => 'Create account';

  @override
  String get auth_no_account => 'New here?';

  @override
  String get auth_forgot_password => 'Forgot password?';

  @override
  String get auth_profile_heading => 'Tell us about yourself';

  @override
  String get auth_register_subtitle =>
      'Fill in your details to set up your account.';

  @override
  String get auth_recover_account => 'Recover account';

  @override
  String get auth_recovery_heading => 'Forgot your password?';

  @override
  String get auth_recovery_subtitle =>
      'Enter your account email to request access recovery.';

  @override
  String get auth_send_recovery => 'Request recovery';

  @override
  String get auth_back_to_login => 'Back to sign in';

  @override
  String get form_name => 'Full name';

  @override
  String get form_name_hint => 'What is your name?';

  @override
  String get form_email => 'Email';

  @override
  String get form_email_hint => 'you@example.com';

  @override
  String get form_password => 'Password';

  @override
  String get form_repeat_password => 'Repeat password';

  @override
  String get form_password_hint => 'Enter your password';

  @override
  String get form_new_password_hint => 'At least 6 characters';

  @override
  String get form_repeat_password_hint => 'Enter your password again';

  @override
  String get form_birth_date => 'Date of birth';

  @override
  String get form_birth_date_hint => 'MM/DD/YYYY';

  @override
  String get form_gender => 'Gender';

  @override
  String get form_gender_hint => 'Select an option';

  @override
  String get gender_female => 'Female';

  @override
  String get gender_male => 'Male';

  @override
  String get gender_non_binary => 'Non-binary';

  @override
  String get gender_prefer_not_to_say => 'Prefer not to say';

  @override
  String get form_required => 'This field is required.';

  @override
  String get form_invalid_email => 'Enter a valid email address.';

  @override
  String get form_password_too_short => 'Use at least 6 characters.';

  @override
  String get form_password_mismatch => 'Passwords do not match.';

  @override
  String get form_show_password => 'Show password';

  @override
  String get form_hide_password => 'Hide password';

  @override
  String get form_select_date => 'Select date';

  @override
  String get root_preparing => 'Preparing the app';

  @override
  String get auth_retry => 'Try again';

  @override
  String get auth_working => 'Please wait…';

  @override
  String get auth_invalid_credentials => 'Incorrect email or password.';

  @override
  String get auth_email_in_use => 'This email is already registered.';

  @override
  String get auth_too_many_requests => 'Too many attempts. Try again later.';

  @override
  String get auth_network_error => 'Check your connection and try again.';

  @override
  String get auth_user_disabled => 'This account has been disabled.';

  @override
  String get auth_not_enabled => 'Email and password sign-in is not enabled.';

  @override
  String get auth_profile_permission_error =>
      'Unable to save your profile. Please contact support.';

  @override
  String get auth_profile_incomplete =>
      'Your account was created, but the profile could not be saved. Contact support before trying again.';

  @override
  String get auth_unknown_error => 'Unable to complete this action. Try again.';

  @override
  String get auth_recovery_sent =>
      'If an account exists for this email, you will receive password reset instructions.';

  @override
  String get common_ok => 'OK';

  @override
  String get auth_recovery_sent_title => 'Check your email';

  @override
  String get auth_failure_title => 'Unable to authenticate';

  @override
  String get form_invalid_date =>
      'Enter a valid date within the allowed range.';
}
