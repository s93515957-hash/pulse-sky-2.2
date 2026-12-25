/// Centralized UI string constants for PULSE SKY 2.0.
///
/// Structured with descriptive keys so these values can later be migrated
/// cleanly into Flutter localization ARB files (`app_en.arb`, etc.).
abstract final class AppStrings {
  // Navigation labels (aligned with approved routes in AppRoutes)
  static const String navHome = 'Home';
  static const String navRun = 'Run';
  static const String navChat = 'Chat';
  static const String navProfile = 'Profile';

  // Authentication labels
  static const String authSignIn = 'Sign In';
  static const String authSignUp = 'Create Account';
  static const String authSignOut = 'Sign Out';
  static const String authEmailLabel = 'Email';
  static const String authPasswordLabel = 'Password';
  static const String authConfirmPasswordLabel = 'Confirm Password';
  static const String authForgotPassword = 'Forgot Password?';
  static const String authUsernameLabel = 'Username';

  // Common action buttons
  static const String actionContinue = 'Continue';
  static const String actionCancel = 'Cancel';
  static const String actionSave = 'Save';
  static const String actionRetry = 'Retry';
  static const String actionDone = 'Done';
  static const String actionBack = 'Back';
  static const String actionReturnHome = 'Return to Home';

  // General status & error messages
  static const String errorGeneric = 'Something went wrong. Please try again.';
  static const String errorNetwork =
      'Unable to connect. Check your internet connection and try again.';
  static const String errorTimeout = 'The request timed out. Please try again.';
  static const String errorRouteNotFound = 'Route not found';
  static const String errorAuthFailed =
      'Authentication failed. Please check your credentials and try again.';
  static const String statusLoading = 'Loading...';
}
