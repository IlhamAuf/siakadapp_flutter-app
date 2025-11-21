/// App-wide constants
class AppConstants {
  AppConstants._();

  // API
  static const String envBaseUrl = 'BASE_URL';
  static const String envApiTimeout = 'API_TIMEOUT';
  
  // Storage Keys
  static const String keyAuthToken = 'auth_token';
  static const String keyUserData = 'user_data';
  static const String keyIsLoggedIn = 'is_logged_in';
  
  // General
  static const int defaultPageSize = 10;
  static const int requestTimeout = 30000; // milliseconds
}
