import 'package:flutter/material.dart';

import '../data_source/local_source/prefs_manager.dart';

class LocaleController extends ChangeNotifier {
  late Locale locale;

  LocaleController() {
    final saved = PreferencesManager().getString(PrefsKeys.language) ?? 'en';
    locale = Locale(saved);
  }

  Future<void> changeLanguage(String languageCode) async {
    if (languageCode == locale.languageCode) return;
    locale = Locale(languageCode);
    await PreferencesManager().setString(PrefsKeys.language, languageCode);
    notifyListeners();
  }
}
