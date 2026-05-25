class AppConstants {
  static const String appName      = 'LaMaquilleuse';
  static const String baseUrl      = 'https://api.lamaquilleuse.fr/api/v1';
  static const String devBaseUrl   = 'http://10.0.2.2:3000/api/v1';

  // Tokens storage keys
  static const String accessTokenKey  = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey         = 'user_data';

  // Pagination
  static const int defaultPageSize = 20;

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}
