import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

// SettingsProvider: keeps dark mode and the language of the whole app.
// MyApp watches it, so when it changes, MaterialApp builds again.
class SettingsProvider extends ChangeNotifier {
  // false = light mode, true = dark mode.
  bool _isDark = false;
  // 'en' or 'ar'.
  String _languageCode = 'en';

  bool get isDark => _isDark;
  String get languageCode => _languageCode;

  // Turns dark mode on (true) or off (false).
  void changeTheme(bool value) {
    _isDark = value;
    notifyListeners();
  }

  // Changes the language. setLocale loads the new JSON file, changes all
  // the texts and flips the layout to right-to-left for Arabic.
  // We WAIT (await) until the new texts are loaded, and only then call
  // notifyListeners(), so the pages build again with the new language.
  Future<void> changeLanguage(BuildContext context, String code) async {
    await context.setLocale(Locale(code));
    _languageCode = code;
    notifyListeners();
  }
}
