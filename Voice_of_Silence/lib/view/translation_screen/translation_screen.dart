import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:voice_of_silence/core/resources/color_manager.dart';
import 'package:voice_of_silence/core/resources/styles.dart';
import 'package:voice_of_silence/core/widget/main_botton.dart';
import '../../controller/themeController.dart';
import '../../core/responsive/responsive_helper.dart';

class TranslationScreen extends StatefulWidget {
  TranslationScreen({super.key});

  @override
  State<TranslationScreen> createState() => _TranslationScreenState();
}

class _TranslationScreenState extends State<TranslationScreen> {
  double volume = 0.75;

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final responsive = context.responsive;

    return Scaffold(
      body: ResponsiveContainer(
        padding: EdgeInsets.all(responsive.scale(20)),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Translation Box
              Container(
                width: double.infinity,
                height: responsive.scale(250),
                decoration: BoxDecoration(
                  border: Border.all(color: ColorManager.darkGreen),
                  color: themeController.themeMode.value == ThemeMode.dark
                      ? ColorManager.white
                      : null,
                  borderRadius: BorderRadius.circular(responsive.scale(12)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: responsive.scale(70),
                      height: responsive.scale(70),
                      decoration: BoxDecoration(
                        color: ColorManager.darkGreen,
                        borderRadius: BorderRadius.circular(responsive.scale(50)),
                      ),
                      child: Icon(
                        Icons.back_hand_outlined,
                        size: responsive.scaleIconSize(40),
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: responsive.scale(10)),
                    Text(
                      "Tap to start translation".tr,
                      style: TextStyle(
                        fontSize: responsive.scaleFontSize(14),
                        color: themeController.themeMode.value == ThemeMode.dark
                            ? ColorManager.white
                            : ColorManager.darkGreen,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: responsive.scale(20)),

              // Start Translation Button
              Center(
                child: MainAppButton(
                  borderColor: themeController.themeMode.value == ThemeMode.dark
                      ? ColorManager.white
                      : null,
                  text: "Start Translation".tr,
                  backgroundColor: ColorManager.darkGreen,
                  textStyle: TextStyle(
                    fontSize: responsive.scaleFontSize(14),
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                  onTap: () {
                    // TODO: Translation logic
                  },
                ),
              ),
              SizedBox(height: responsive.scale(20)),

              // Quick Phrases
              Text(
                "Quick Phrases".tr,
                style: TextStyle(
                  fontSize: responsive.scaleFontSize(20),
                  fontWeight: FontWeight.bold,
                  color: themeController.themeMode.value == ThemeMode.dark
                      ? ColorManager.white
                      : ColorManager.darkGreen,
                ),
              ),
              SizedBox(height: responsive.scale(20)),
              Wrap(
                spacing: responsive.scale(10),
                runSpacing: responsive.scale(10),
                children: [
                  _quickPhraseChip("Hello".tr, themeController, responsive),
                  _quickPhraseChip("Thank you".tr, themeController, responsive),
                  _quickPhraseChip("Yes".tr, themeController, responsive),
                  _quickPhraseChip("No".tr, themeController, responsive),
                  _quickPhraseChip("Help".tr, themeController, responsive),
                ],
              ),
              SizedBox(height: responsive.scale(20)),

              // Volume Slider
              Container(
                width: double.infinity,
                height: responsive.scale(60),
                decoration: BoxDecoration(
                  border: Border.all(color: ColorManager.darkGreen),
                  color: themeController.themeMode.value == ThemeMode.dark
                      ? ColorManager.white
                      : null,
                  borderRadius: BorderRadius.circular(responsive.scale(20)),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: responsive.scale(15)),
                  child: Row(
                    children: [
                      Icon(
                        Icons.volume_up_outlined,
                        color: ColorManager.darkGreen,
                        size: responsive.scaleIconSize(30),
                      ),
                      SizedBox(width: responsive.scale(10)),
                      Expanded(
                        child: Slider(
                          value: volume,
                          min: 0,
                          max: 1,
                          divisions: 100,
                          activeColor: ColorManager.darkGreen,
                          inactiveColor: ColorManager.lightGrey,
                          onChanged: (value) {
                            setState(() {
                              volume = value;
                            });
                            // TODO: send volume to glove
                          },
                        ),
                      ),
                      SizedBox(width: responsive.scale(10)),
                      Text(
                        "${(volume * 100).round()}%",
                        style: TextStyle(
                          fontSize: responsive.scaleFontSize(14),
                          color: themeController.themeMode.value == ThemeMode.dark
                              ? ColorManager.white
                              : ColorManager.darkGreen,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _quickPhraseChip(
    String text, ThemeController themeController, ResponsiveHelper responsive) {
  return GestureDetector(
    onTap: () {},
    child: Container(
      padding: EdgeInsets.symmetric(
        horizontal: responsive.scale(16),
        vertical: responsive.scale(8),
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: themeController.themeMode.value == ThemeMode.dark
              ? ColorManager.white
              : ColorManager.darkGreen,
        ),
        borderRadius: BorderRadius.circular(responsive.scale(20)),
        color: Colors.transparent,
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: responsive.scaleFontSize(14),
          color: themeController.themeMode.value == ThemeMode.dark
              ? ColorManager.white
              : ColorManager.darkGreen,
        ),
      ),
    ),
  );
}
