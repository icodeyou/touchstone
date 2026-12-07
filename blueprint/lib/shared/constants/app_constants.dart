class AppConstants {
  // ---------------------------------------------------------------------------
  // Layout
  /// Portrait aspect ratio (width / height) of a phone, used on web to scale
  /// text as on a phone of the same height.
  static const double portraitAspectRatio = 9 / 19.5;
  // ---------------------------------------------------------------------------
  // Logging
  static const int logStacktraceNumber = 5;
  // ---------------------------------------------------------------------------
  // Network
  static const String goRestBaseUrl = 'https://gorest.co.in/public/v2';
  static const String goRestApiToken = String.fromEnvironment(
    'GOREST_API_TOKEN',
  );
  // ---------------------------------------------------------------------------
}
