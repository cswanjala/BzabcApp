class AppConstants {
  /// Backend Strings
  static const base = 'https://api.gravitybrain.com';

  /// authorization
  static const auth = '1.0/session'; // POST
  static const studentLogin = '1.0/auth/student-login'; // POST

  /// profile and information
  static const user = '1.0/user'; // GET
  static const studentsMy = '1.0/students/my'; // GET 
  static const addresses = '1.0/user/addresses'; // GET

  /// Messaging
  static const messagesUnread = '1.0/messages/unread';

  static url(String uri) => "$base/$uri";

  static const String baseUrl = "https://api.gravitybrain.com";

  /// Links
  static final privacyLink =
      Uri(scheme: 'https', host: 'gravitybrain.com', path: 'privacy-policy');
  static final termsLink =
      Uri(scheme: 'https', host: 'bzabc.tv', path: 'terms');
  static final appStoreLink =
      Uri(scheme: 'https', host: 'bzabc.tv', path: 'store');
}
