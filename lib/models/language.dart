enum Language {
  english,
  swahili,
}

extension LanguageExtension on Language {
  String get displayName {
    switch (this) {
      case Language.english:
        return 'English';
      case Language.swahili:
        return 'Swahili';
    }
  }

  String get code {
    switch (this) {
      case Language.english:
        return 'en';
      case Language.swahili:
        return 'sw';
    }
  }
}
