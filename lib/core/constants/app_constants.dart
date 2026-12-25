/// App-wide compile-time constants for PULSE SKY 2.0.
///
/// Theme tokens live in `app_theme.dart` and route paths live in
/// `app_router.dart`. Keep this file strictly for global configuration,
/// storage keys, network timeouts, and shared limits.
abstract final class AppConstants {
  // App identity
  static const String appName = 'PULSE SKY 2.0';
  static const String appTagline = 'ONE WORLD. EVERY CONNECTION.';
  static const String appVersion = '2.0.0';

  // Local storage / SharedPreferences keys
  static const String prefThemeMode = 'theme_mode';
  static const String prefOnboardingComplete = 'onboarding_complete';
  static const String prefLastSyncedAt = 'last_synced_at';

  // Network & request defaults
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
  static const Duration sendTimeout = Duration(seconds: 15);

  // Pagination & input limits
  static const int defaultPageSize = 20;
  static const int maxUsernameLength = 24;
  static const int minUsernameLength = 3;
  static const int maxBioLength = 160;
  static const int maxMessageLength = 1000;

  // Motion & UI timing
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 350);
  static const Duration snackBarDuration = Duration(seconds: 3);
  static const Duration debounceDuration = Duration(milliseconds: 300);
}
