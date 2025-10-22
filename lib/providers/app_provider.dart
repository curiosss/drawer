import 'package:drawer/core/network/network_service.dart';
import 'package:drawer/core/storage/storage_hive.dart';
import 'package:flutter/material.dart';

class AppProvider with ChangeNotifier {
  List<String> languageCodes = ['ru', 'en'];
  List<String> languages = ['Русский', 'English'];

  StorageHive? storageHive;
  NetworkService? networkService;

  String locale = 'ru';
  ThemeMode themeMode = ThemeMode.light;

  Future<void> init(StorageHive? storage, NetworkService? network) async {
    try {
      storageHive = storage;
      networkService = network;

      final lc = storage?.box?.get('locale');
      if (lc != null) {
        _setLocale(lc, save: false);
      }

      final savedTheme = storage?.box?.get('themeMode');
      if (savedTheme != null) {
        _setThemeMode(_themeModeFromString(savedTheme), save: false);
      }
    } catch (e) {
      debugPrint("Init error: $e");
    }
  }

  void changeLocale(String lc) {
    if (lc == locale) return;
    _setLocale(lc);
    storageHive?.box?.put('locale', lc);
  }

  void _setLocale(String lc, {bool save = true}) {
    locale = lc;
    networkService?.changeLocale(lc);
    if (save) storageHive?.box?.put('locale', lc);
    notifyListeners();
  }

  void changeThemeMode(ThemeMode mode) {
    if (mode == themeMode) return;
    _setThemeMode(mode);
    storageHive?.box?.put('themeMode', _themeModeToString(mode));
  }

  void _setThemeMode(ThemeMode mode, {bool save = true}) {
    themeMode = mode;
    if (save) storageHive?.box?.put('themeMode', _themeModeToString(mode));
    notifyListeners();
  }

  String _themeModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }

  ThemeMode _themeModeFromString(String value) {
    switch (value) {
      case 'dark':
        return ThemeMode.dark;
      case 'system':
        return ThemeMode.system;
      case 'light':
      default:
        return ThemeMode.light;
    }
  }
}
