import 'package:flutter_riverpod/flutter_riverpod.dart';

final languageProvider = StateProvider<LanguageNotifier>(
  (ref) => LanguageNotifier(),
);

class LanguageNotifier extends StateNotifier<String> {
  String language = '🇬🇧';
  LanguageNotifier() : super('🇬🇧');

  void setLanguage(String newLanguage) {
    language = newLanguage;
  }
}
