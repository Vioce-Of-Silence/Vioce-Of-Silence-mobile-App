import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../../controller/themeController.dart';
import '../../../core/resources/color_manager.dart';
import '../../../core/resources/styles.dart';
import '../../../core/responsive/responsive_helper.dart';

class profileOptions extends StatelessWidget {
  profileOptions({
    super.key,
    required this.onTap,
    required this.text,
    required this.icon,
    required this.iconColor,
  });

  final VoidCallback onTap;
  final IconData icon;
  final String text;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final responsive = context.responsive;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: responsive.scale(8)),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: responsive.scale(20)),
            SizedBox(width: responsive.scale(20)),
            Text(
              text,
              style: themeController.themeMode.value == ThemeMode.dark
                  ? TextStyles.font20BlackBold.copyWith(
                color: ColorManager.white,
                fontSize: responsive.scaleFontSize(16),
              )
                  : TextStyles.font16greenSemiBold.copyWith(
                fontSize: responsive.scaleFontSize(16),
              ),
            ),
            Spacer(),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: themeController.themeMode.value == ThemeMode.dark
                  ? ColorManager.white
                  : ColorManager.darkGreen,
              size: responsive.scale(16),
            ),
          ],
        ),
      ),
    );
  }
}
