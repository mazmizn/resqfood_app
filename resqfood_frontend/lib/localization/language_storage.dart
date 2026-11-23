import 'package:shared_preferences/shared_preferences.dart';

import 'app_localizations.dart';

class LanguageStorage {
  static const _languageKey = 'app_language';

  Future<AppLanguage?> readLanguage() async {
    final preferences = await SharedPreferences.getInstance();
    final value = preferences.getString(_languageKey);
    return value == null ? null : AppLanguage.fromCode(value);
  }

  Future<void> saveLanguage(AppLanguage language) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_languageKey, language.code);
  }
}
