import 'package:bzabcflutter/app/core/values/language_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  static late SharedPreferences _sharedPreferences;

<<<<<<< HEAD
  final AppPreferences _localStorage =
      Get.find(tag: (AppPreferences).toString());

  static const prefsKeyLang = "PREFS_KEY_LANG";
  static const prefsKeyOnboardingScreen = "PREFS_KEY_ONBOARDING_SCREEN";
  static const prefsKeyIsUserLoggedIn = "PREFS_KEY_IS_USER_LOGGED_IN";
  static const prefsKeyToken = "PREFS_KEY_TOKEN";
  static const prefsKeyUserRole = "PREFS_KEY_USER_ROLE";
  static const prefsKeyUserEmail = "PREFS_KEY_USER_EMAIL";
=======
  static const PREFS_KEY_LANG = "PREFS_KEY_LANG";
  static const PREFS_KEY_ONBOARDING_SCREEN = "PREFS_KEY_ONBOARDING_SCREEN";
  static const PREFS_KEY_IS_USER_LOGGED_IN = "PREFS_KEY_IS_USER_LOGGED_IN";
  static const PREFS_KEY_TOKEN = "PREFS_KEY_TOKEN";
  static const PREFS_KEY_USER_ROLE = "PREFS_KEY_USER_ROLE";
  static const PREFS_KEY_USER_EMAIL = "PREFS_KEY_USER_EMAIL";
>>>>>>> review

  static init() async =>
      _sharedPreferences = await SharedPreferences.getInstance();

  Future<String> getAppLanguage() async {
    String? language = _sharedPreferences.getString(prefsKeyLang);

    if (language != null && language.isNotEmpty) {
      return language;
    } else {
      return LanguageType.english.getValue();
    }
  }

  Future<void> setLanguageChanged() async {
    String currentLanguage = await getAppLanguage();
    if (currentLanguage == LanguageType.arabic.getValue()) {
      // save prefs with english lang
      _sharedPreferences.setString(
          prefsKeyLang, LanguageType.english.getValue());
    } else {
      // save prefs with arabic lang
      _sharedPreferences.setString(
          prefsKeyLang, LanguageType.arabic.getValue());
    }
  }


  static Future<void> setOnBoardingScreenViewed() async {
    _sharedPreferences.setBool(prefsKeyOnboardingScreen, true);
  }

  static Future<bool> isOnBoardingScreenViewed() async {
    return _sharedPreferences.getBool(prefsKeyOnboardingScreen) ?? false;
  }

  static Future setUserToken(String token) async =>
      await _sharedPreferences.setString(prefsKeyToken, token);

  static Future<String> getUserToken() async {
    return _sharedPreferences.getString(prefsKeyToken) ?? "";
  }

  static Future setIsUserLoggedIn(bool value) async {
    _sharedPreferences.setBool(prefsKeyIsUserLoggedIn, value);
  }

  static Future isUserLoggedIn() async =>
<<<<<<< HEAD
      _sharedPreferences.getBool(prefsKeyIsUserLoggedIn) ?? false;
=======
      _sharedPreferences.getBool(PREFS_KEY_IS_USER_LOGGED_IN) ?? false;
>>>>>>> review

  static Future setUserRole(String role) async =>
      await _sharedPreferences.setString(prefsKeyUserRole, role);

  static Future<void> logout() async =>
      await _sharedPreferences.remove(prefsKeyIsUserLoggedIn);

  static Future setUserEmail(String value) async =>
      await _sharedPreferences.setString(prefsKeyUserEmail, value);
}
