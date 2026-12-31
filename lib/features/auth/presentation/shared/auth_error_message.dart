import '../../../../l10n/generated/app_localizations.dart';

String authErrorMessage(AppLocalizations loc, String? code) => switch (code) {
  'invalid-email' => loc.form_invalid_email,
  'invalid-credential' || 'user-not-found' || 'wrong-password' => loc.auth_invalid_credentials,
  'email-already-in-use' => loc.auth_email_in_use,
  'weak-password' => loc.form_password_too_short,
  'too-many-requests' => loc.auth_too_many_requests,
  'network-request-failed' || 'unavailable' => loc.auth_network_error,
  'user-disabled' => loc.auth_user_disabled,
  'operation-not-allowed' => loc.auth_not_enabled,
  'permission-denied' => loc.auth_profile_permission_error,
  'profile-incomplete' => loc.auth_profile_incomplete,
  _ => loc.auth_unknown_error,
};
