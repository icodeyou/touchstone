class AppConstants {
  // ---------------------------------------------------------------------------
  // Logging
  static const int logStacktraceNumber = 5;
  // ---------------------------------------------------------------------------
  // Layout
  /// Portrait aspect ratio (width / height), used to cap the app width in a
  /// landscape web browser.
  static const double portraitAspectRatio = 9 / 19.5;
  // ---------------------------------------------------------------------------
  // Network
  static const String goRestBaseUrl = 'https://gorest.co.in/public/v2';
  static const String goRestApiToken = String.fromEnvironment(
    'GOREST_API_TOKEN',
  );
  // ---------------------------------------------------------------------------
}
