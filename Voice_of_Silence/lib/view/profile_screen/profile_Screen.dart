import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:voice_of_silence/core/resources/assets_manager.dart';
import 'package:voice_of_silence/core/resources/color_manager.dart';
import 'package:voice_of_silence/core/resources/styles.dart';
import 'package:voice_of_silence/view/auth/login/login_screen.dart';
import 'package:voice_of_silence/view/profile_screen/widgets/profile_options.dart';

import '../../controller/themeController.dart';
import '../../core/responsive/responsive_helper.dart';
import '../../core/widget/main_botton.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final responsive = context.responsive;

    return Scaffold(
      body: SafeArea(
        child: ResponsiveContainer(
          padding: EdgeInsets.all(responsive.scale(20)),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: responsive.scale(60),
                  child: Icon(
                    Icons.person_outline,
                    size: responsive.scale(48),
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: responsive.scale(20)),
                Text(
                  "John Doe".tr,
                  style: themeController.themeMode.value == ThemeMode.dark
                      ? TextStyles.font16greenSemiBold.copyWith(
                    color: ColorManager.white,
                    fontSize: responsive.scaleFontSize(16),
                  )
                      : TextStyles.font16greenSemiBold.copyWith(
                    fontSize: responsive.scaleFontSize(16),
                  ),
                ),
                SizedBox(height: responsive.scale(3)),
                Text(
                  "Primary User".tr,
                  style: themeController.themeMode.value == ThemeMode.dark
                      ? TextStyles.font14whiteMedium.copyWith(
                    color: ColorManager.white,
                    fontSize: responsive.scaleFontSize(14),
                  )
                      : TextStyles.font12BlackLight.copyWith(
                    fontSize: responsive.scaleFontSize(12),
                  ),
                ),
                SizedBox(height: responsive.scale(20)),
                InkWell(
                  onTap: () {},
                  child: Container(
                    width: responsive.scale(180),
                    height: responsive.scale(50),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(responsive.scale(12)),
                      border: Border.all(
                          color: themeController.themeMode.value == ThemeMode.dark
                              ? ColorManager.white
                              : ColorManager.darkGreen),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.edit,
                          color: themeController.themeMode.value == ThemeMode.dark
                              ? ColorManager.white
                              : ColorManager.darkGreen,
                          size: responsive.scale(20),
                        ),
                        SizedBox(width: responsive.scale(10)),
                        Text(
                          "Edit Profile".tr,
                          style: themeController.themeMode.value == ThemeMode.dark
                              ? TextStyles.font20BlackBold.copyWith(
                            color: ColorManager.white,
                            fontSize: responsive.scaleFontSize(16),
                          )
                              : TextStyles.font16greenSemiBold.copyWith(
                            fontSize: responsive.scaleFontSize(16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: responsive.scale(20)),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: responsive.scale(120),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(responsive.scale(12)),
                            border: Border.all(
                                color: themeController.themeMode.value == ThemeMode.dark
                                    ? ColorManager.white
                                    : ColorManager.darkGreen)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "1212",
                              style: themeController.themeMode.value == ThemeMode.dark
                                  ? TextStyles.font20BlackBold.copyWith(
                                color: ColorManager.white,
                                fontSize: responsive.scaleFontSize(20),
                              )
                                  : TextStyles.font20BlackBold.copyWith(
                                fontSize: responsive.scaleFontSize(20),
                              ),
                            ),
                            SizedBox(height: responsive.scale(10)),
                            Text(
                              "Translations".tr,
                              style: themeController.themeMode.value == ThemeMode.dark
                                  ? TextStyles.font20BlackBold.copyWith(
                                color: ColorManager.white,
                                fontSize: responsive.scaleFontSize(12),
                              )
                                  : TextStyles.font12BlackLight.copyWith(
                                fontSize: responsive.scaleFontSize(12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: responsive.scale(10)),
                    Expanded(
                      child: Container(
                        height: responsive.scale(120),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(responsive.scale(12)),
                            border: Border.all(
                                color: themeController.themeMode.value == ThemeMode.dark
                                    ? ColorManager.white
                                    : ColorManager.darkGreen)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "28",
                              style: themeController.themeMode.value == ThemeMode.dark
                                  ? TextStyles.font20BlackBold.copyWith(
                                color: ColorManager.white,
                                fontSize: responsive.scaleFontSize(20),
                              )
                                  : TextStyles.font20BlackBold.copyWith(
                                fontSize: responsive.scaleFontSize(20),
                              ),
                            ),
                            SizedBox(height: responsive.scale(10)),
                            Text(
                              "Gestures".tr,
                              style: themeController.themeMode.value == ThemeMode.dark
                                  ? TextStyles.font20BlackBold.copyWith(
                                color: ColorManager.white,
                                fontSize: responsive.scaleFontSize(12),
                              )
                                  : TextStyles.font12BlackLight.copyWith(
                                fontSize: responsive.scaleFontSize(12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: responsive.scale(10)),
                    Expanded(
                      child: Container(
                        height: responsive.scale(120),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(responsive.scale(12)),
                            border: Border.all(
                                color: themeController.themeMode.value == ThemeMode.dark
                                    ? ColorManager.white
                                    : ColorManager.darkGreen)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "45",
                              style: themeController.themeMode.value == ThemeMode.dark
                                  ? TextStyles.font20BlackBold.copyWith(
                                color: ColorManager.white,
                                fontSize: responsive.scaleFontSize(20),
                              )
                                  : TextStyles.font20BlackBold.copyWith(
                                fontSize: responsive.scaleFontSize(20),
                              ),
                            ),
                            SizedBox(height: responsive.scale(10)),
                            Text(
                              "Hours Used".tr,
                              style: themeController.themeMode.value == ThemeMode.dark
                                  ? TextStyles.font20BlackBold.copyWith(
                                color: ColorManager.white,
                                fontSize: responsive.scaleFontSize(12),
                              )
                                  : TextStyles.font12BlackLight.copyWith(
                                fontSize: responsive.scaleFontSize(12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: responsive.scale(20)),
                Column(
                  children: [
                    profileOptions(
                        onTap: () {},
                        iconColor: themeController.themeMode.value == ThemeMode.dark
                            ? ColorManager.white
                            : ColorManager.darkGreen,
                        text: "Favorite".tr,
                        icon: Icons.favorite_border),
                    SizedBox(height: responsive.scale(10)),
                    profileOptions(
                        onTap: () {},
                        iconColor: themeController.themeMode.value == ThemeMode.dark
                            ? ColorManager.white
                            : ColorManager.darkGreen,
                        text: "Custom Gestures".tr,
                        icon: Icons.back_hand_outlined),
                    SizedBox(height: responsive.scale(10)),
                    profileOptions(
                        onTap: () {},
                        iconColor: themeController.themeMode.value == ThemeMode.dark
                            ? ColorManager.white
                            : ColorManager.darkGreen,
                        text: "Export Data".tr,
                        icon: Icons.import_export),
                    SizedBox(height: responsive.scale(10)),
                    profileOptions(
                        onTap: () {
                          Get.offAll(() => LoginScreen());
                        },
                        iconColor: Colors.red,
                        text: "Logout".tr,
                        icon: Icons.logout),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
