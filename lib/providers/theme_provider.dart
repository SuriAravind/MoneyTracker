import 'package:flutter/material.dart';
import '../utils/app_strings.dart';

enum AppFontSize { small, medium, large, extraLarge }

class ThemeProvider with ChangeNotifier {
  bool _isDark = false;
  AppFontSize _fontSize = AppFontSize.medium;
  AppLanguage _language = AppLanguage.english;
  
  bool get isDark => _isDark;
  AppFontSize get fontSize => _fontSize;
  AppLanguage get language => _language;
  
  ThemeMode get themeMode => _isDark ? ThemeMode.dark : ThemeMode.light;

  double get textScaleFactor {
    switch (_fontSize) {
      case AppFontSize.small: return 1.0;
      case AppFontSize.medium: return 1.15;
      case AppFontSize.large: return 1.30;
      case AppFontSize.extraLarge: return 1.50;
    }
  }

  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }

  void setFontSize(AppFontSize newSize) {
    if (_fontSize != newSize) {
      _fontSize = newSize;
      notifyListeners();
    }
  }

  void setLanguage(AppLanguage newLang) {
    if (_language != newLang) {
      _language = newLang;
      notifyListeners();
    }
  }
}
