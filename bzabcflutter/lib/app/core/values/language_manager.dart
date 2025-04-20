enum LanguageType { english, arabic, hindi }

const String arabic = "ar";
const String english = "en";
const String hindi = "hi";

extension LanguageTypeExtension on LanguageType {
  String getValue() {
    switch (this) {
      case LanguageType.english:
        return "en";
      case LanguageType.arabic:
        return "ar";
      case LanguageType.hindi:
        return 'hi';
    }
  }
}
