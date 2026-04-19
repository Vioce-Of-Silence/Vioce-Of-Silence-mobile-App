import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:voice_of_silence/core/resources/color_manager.dart';
import 'package:voice_of_silence/core/resources/styles.dart';

import '../../controller/language_controller.dart';
import '../../controller/themeController.dart';
import '../../core/widget/language_bottom_sheet.dart';
import '../../core/responsive/responsive_helper.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  double volume = 0.75;
  double speechRate = 0.75;
  bool connected = false;
  bool vibrateFeedBack = false;
  bool notifications = false;

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final languageController = Get.find<LanguageController>();
    final responsive = context.responsive;

    return Scaffold(
      body: ResponsiveContainer(
        padding: EdgeInsets.all(responsive.scale(20)),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Voice Settings
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(responsive.scale(12)),
                  color: themeController.themeMode.value == ThemeMode.dark
                      ? ColorManager.white
                      : null,
                  border: Border.all(color: ColorManager.darkGreen),
                ),
                child: Padding(
                  padding: EdgeInsets.all(responsive.scale(20)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.volume_up_outlined,
                              color: ColorManager.darkGreen,
                              size: responsive.scale(24)),
                          SizedBox(width: responsive.scale(10)),
                          Text(
                            "Voice Settings".tr,
                            style: TextStyles.font16greenSemiBold
                                .copyWith(fontSize: responsive.scaleFontSize(16)),
                          ),
                        ],
                      ),
                      SizedBox(height: responsive.scale(24)),

                      // Volume Slider
                      Row(
                        children: [
                          Text(
                            "Volume".tr,
                            style: TextStyle(
                              color: themeController.themeMode.value == ThemeMode.dark
                                  ? ColorManager.black
                                  : null,
                              fontSize: responsive.scaleFontSize(14),
                            ),
                          ),
                          Spacer(),
                          Text(
                            "${(volume * 100).round()}%",
                            style: TextStyles.font14greenMedium.copyWith(
                                fontSize: responsive.scaleFontSize(14)),
                          ),
                        ],
                      ),
                      SizedBox(height: responsive.scale(8)),
                      Slider(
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
                        },
                      ),
                      SizedBox(height: responsive.scale(16)),

                      // Speech Rate Slider
                      Row(
                        children: [
                          Text(
                            "Speech Rate".tr,
                            style: TextStyle(
                              color: themeController.themeMode.value == ThemeMode.dark
                                  ? ColorManager.black
                                  : null,
                              fontSize: responsive.scaleFontSize(14),
                            ),
                          ),
                          Spacer(),
                          Text(
                            "${(speechRate * 100).round()}%",
                            style: TextStyles.font14greenMedium.copyWith(
                                fontSize: responsive.scaleFontSize(14)),
                          ),
                        ],
                      ),
                      SizedBox(height: responsive.scale(8)),
                      Slider(
                        value: speechRate,
                        min: 0,
                        max: 1,
                        divisions: 100,
                        activeColor: ColorManager.darkGreen,
                        inactiveColor: ColorManager.lightGrey,
                        onChanged: (value) {
                          setState(() {
                            speechRate = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: responsive.scale(20)),

              // Device Settings
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: ColorManager.darkGreen),
                  color: themeController.themeMode.value == ThemeMode.dark
                      ? ColorManager.white
                      : null,
                  borderRadius: BorderRadius.circular(responsive.scale(12)),
                ),
                child: Padding(
                  padding: EdgeInsets.all(responsive.scale(20)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.bluetooth,
                              color: ColorManager.darkGreen,
                              size: responsive.scale(24)),
                          SizedBox(width: responsive.scale(10)),
                          Text(
                            "Device".tr,
                            style: TextStyles.font16greenSemiBold
                                .copyWith(fontSize: responsive.scaleFontSize(16)),
                          )
                        ],
                      ),
                      SizedBox(height: responsive.scale(12)),
                      Row(
                        children: [
                          Text(
                            "Auto-connect".tr,
                            style: TextStyles.font14greenMedium
                                .copyWith(fontSize: responsive.scaleFontSize(14)),
                          ),
                          Spacer(),
                          Switch(
                            value: connected,
                            activeColor: ColorManager.darkGreen,
                            onChanged: (value) {
                              setState(() {
                                connected = value;
                              });
                            },
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            "Vibrate Feedback".tr,
                            style: TextStyles.font14greenMedium
                                .copyWith(fontSize: responsive.scaleFontSize(14)),
                          ),
                          Spacer(),
                          Switch(
                            value: vibrateFeedBack,
                            activeColor: ColorManager.darkGreen,
                            onChanged: (value) {
                              setState(() {
                                vibrateFeedBack = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: responsive.scale(20)),

              // App Preferences
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: ColorManager.darkGreen),
                  color: themeController.themeMode.value == ThemeMode.dark
                      ? ColorManager.white
                      : null,
                  borderRadius: BorderRadius.circular(responsive.scale(12)),
                ),
                child: Padding(
                  padding: EdgeInsets.all(responsive.scale(20)),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.settings,
                              color: ColorManager.darkGreen,
                              size: responsive.scale(24)),
                          SizedBox(width: responsive.scale(10)),
                          Text(
                            "App Preference".tr,
                            style: TextStyles.font16greenSemiBold
                                .copyWith(fontSize: responsive.scaleFontSize(16)),
                          )
                        ],
                      ),
                      SizedBox(height: responsive.scale(20)),
                      Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.language,
                                  color: ColorManager.darkGreen,
                                  size: responsive.scale(24)),
                              SizedBox(width: responsive.scale(10)),
                              Text(
                                "Language".tr,
                                style: TextStyles.font16greenSemiBold
                                    .copyWith(fontSize: responsive.scaleFontSize(16)),
                              ),
                              Spacer(),
                              TextButton(
                                onPressed: () {
                                  LanguageBottomSheet.show(context);
                                },
                                child: Text(
                                  "${languageController.currentLanguage.name} >",
                                  style: TextStyles.font16greenSemiBold
                                      .copyWith(fontSize: responsive.scaleFontSize(16)),
                                ),
                              )
                            ],
                          ),
                          SizedBox(height: responsive.scale(12)),
                          Row(
                            children: [
                              Icon(Icons.dark_mode,
                                  color: ColorManager.darkGreen,
                                  size: responsive.scale(24)),
                              SizedBox(width: responsive.scale(10)),
                              Text(
                                "Dark Mode".tr,
                                style: TextStyles.font14greenMedium
                                    .copyWith(fontSize: responsive.scaleFontSize(14)),
                              ),
                              Spacer(),
                              Switch(
                                value: themeController.isDark,
                                activeColor: ColorManager.darkGreen,
                                onChanged: (value) {
                                  setState(() {
                                    themeController.toggleTheme();
                                  });
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: responsive.scale(12)),
                          Row(
                            children: [
                              Icon(Icons.notifications,
                                  color: ColorManager.darkGreen,
                                  size: responsive.scale(24)),
                              SizedBox(width: responsive.scale(10)),
                              Text(
                                "Notifications".tr,
                                style: TextStyles.font14greenMedium
                                    .copyWith(fontSize: responsive.scaleFontSize(14)),
                              ),
                              Spacer(),
                              Switch(
                                value: notifications,
                                activeColor: ColorManager.darkGreen,
                                onChanged: (value) {
                                  setState(() {
                                    notifications = value;
                                  });
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: responsive.scale(12)),
                          Row(
                            children: [
                              Icon(Icons.privacy_tip_outlined,
                                  color: ColorManager.darkGreen,
                                  size: responsive.scale(24)),
                              SizedBox(width: responsive.scale(10)),
                              Text(
                                "Privacy".tr,
                                style: TextStyles.font16greenSemiBold
                                    .copyWith(fontSize: responsive.scaleFontSize(16)),
                              ),
                              Spacer(),
                              TextButton(
                                onPressed: () {},
                                child: Text(
                                  "Manage >".tr,
                                  style: TextStyles.font16greenSemiBold
                                      .copyWith(fontSize: responsive.scaleFontSize(16)),
                                ),
                              )
                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
