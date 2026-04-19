import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/language_controller.dart';
import '../resources/assets_manager.dart';
import '../resources/styles.dart';

class LanguageBottomSheet extends StatelessWidget {
  const LanguageBottomSheet({super.key});

  // Map language names to language codes
  static String _getLanguageCode(String languageName) {
    switch (languageName) {
      case 'English':
        return 'en';
      case 'Arabic':
        return 'ar';
      default:
        return 'en';
    }
  }

  // Helper method to get current language name
  static String _getCurrentLanguageName() {
    final languageController = Get.find<LanguageController>();
    String currentCode = languageController.currentLocale.value.languageCode;
    switch (currentCode) {
      case 'en':
        return 'English';
      case 'ar':
        return 'Arabic';
      default:
        return 'English';
    }
  }

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: Colors.white,
      builder: (context) => const LanguageBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final languageController = Get.find<LanguageController>();
    String selectedLanguage = _getCurrentLanguageName();

    return StatefulBuilder(
      builder: (context, setState) {
        return Padding(
          padding:
          const EdgeInsets.only(left: 20.0, right: 20, bottom: 20, top: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Divider(
                thickness: 4,
                color: Colors.grey,
                indent: 150,
                endIndent: 150,
                radius: BorderRadius.circular(12),
              ),
              _buildLanguageTile(
                context,
                'English',
                IconsAssets.english,
                selectedLanguage,
                    (v) {
                  setState(() => selectedLanguage = v);
                },
              ),
              const SizedBox(height: 12),
              _buildLanguageTile(
                context,
                'Arabic',
                IconsAssets.arabic,
                selectedLanguage,
                    (v) {
                  setState(() => selectedLanguage = v);
                },
              ),
             // const SizedBox(height: 12),
              // _buildLanguageTile(
              //   'German',
              //   IconsAssets.german,
              //   selectedLanguage,
              //       (v) {
              //     setState(() => selectedLanguage = v);
              //   },
              // ),
               const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0C3C46),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () async {
                    // Convert language name to code and apply change
                    String languageCode = _getLanguageCode(selectedLanguage);
                    await languageController.changeLanguage(languageCode);

                    // Close bottom sheet
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Submit'.tr,
                    style: TextStyles.font14whiteMedium),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLanguageTile(
      BuildContext context,
      String language,
      String flagPath,
      String selectedLanguage,
      Function(String) onSelect,
      ) {
    return ListTile(
      leading: Image.asset(
        flagPath,
        width: 36,
        height: 36,
      ),
      title: Text(
        language,
        style: TextStyles.font14blackMedium,
      ),
      trailing: selectedLanguage == language
          ? const Icon(Icons.radio_button_checked, color: Colors.black)
          : const Icon(Icons.radio_button_off, color: Colors.black),
      onTap: () {
        onSelect(language);
      },
    );
  }
}
