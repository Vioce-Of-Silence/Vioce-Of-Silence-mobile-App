import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Language Controller
/// Manages app language/locale selection and persistence
class LanguageController extends GetxController {
  // Observable current locale
  final Rx<Locale> currentLocale = const Locale('en').obs;

  // Supported languages - English and Arabic only
  static const List<LanguageModel> supportedLanguages = [
    LanguageModel(code: 'en', country: 'US', name: 'English', flag: '🇺🇸'),
    LanguageModel(code: 'ar', country: 'EG', name: 'العربية', flag: '🇸🇦'),
  ];


  @override
  void onInit() {
    super.onInit();
    _loadSavedLanguage();
  }

  /// Load saved language from SharedPreferences
  Future<void> _loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();

    final code = prefs.getString('language_code') ?? 'en';
    final country = prefs.getString('country_code') ?? 'US';

    currentLocale.value = Locale(code, country);

    Get.updateLocale(Locale(code, country));
  }


  /// Change language
  Future<void> changeLanguage(String languageCode) async {
    try {
      final lang = supportedLanguages.firstWhere((l) => l.code == languageCode);

      currentLocale.value = Locale(lang.code, lang.country);

      Get.updateLocale(Locale(lang.code, lang.country));

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('language_code', lang.code);
      await prefs.setString('country_code', lang.country);

    } catch (e) {
      print('Error changing language: $e');
  }
  }

  /// Get language name by code
  String _getLanguageName(String code) {
    return supportedLanguages
        .firstWhere((lang) => lang.code == code,
            orElse: () => supportedLanguages[0])
        .name;
  }

  /// Get current language model
  LanguageModel get currentLanguage {
    return supportedLanguages.firstWhere(
      (lang) => lang.code == currentLocale.value.languageCode,
      orElse: () => supportedLanguages[0],
    );
  }

  /// Check if text direction is RTL
  bool get isRTL => currentLocale.value.languageCode == 'ar';
}

/// Language Model
class LanguageModel {
  final String code;
  final String country;
  final String name;
  final String flag;

  const LanguageModel({
    required this.code,
    required this.country,
    required this.name,
    required this.flag,
  });
}

