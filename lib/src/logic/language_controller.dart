import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LanguageController extends GetxController {
  final _storage = GetStorage();
  final _localeKey = 'selected_locale';

  Rx<Locale> currentLocale = const Locale('en', 'US').obs;

  @override
  void onInit() {
    super.onInit();
    _loadSavedLocale();
  }

  void _loadSavedLocale() {
    final savedLangCode = _storage.read<String>(_localeKey);
    if (savedLangCode != null) {
      final parts = savedLangCode.split('_');
      if (parts.length == 2) {
        currentLocale.value = Locale(parts[0], parts[1]);
        // Update GetX locale immediately
        Get.updateLocale(currentLocale.value);
      }
    }
  }

  void changeLanguage(Locale locale) {
    currentLocale.value = locale;
    _storage.write(_localeKey, "${locale.languageCode}_${locale.countryCode}");

    // Update GetX locale
    Get.updateLocale(locale);

    // Force a rebuild of the entire app
    update();

    // Optional: Add a small delay to ensure storage is written
    Future.delayed(const Duration(milliseconds: 100), () {
      currentLocale.refresh();
    });
  }
}