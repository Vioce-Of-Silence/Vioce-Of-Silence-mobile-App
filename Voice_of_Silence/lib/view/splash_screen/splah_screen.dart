import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voice_of_silence/core/resources/styles.dart';
import 'package:voice_of_silence/core/responsive/responsive_helper.dart';

import '../../controller/themeController.dart';
import '../dashboard_screen/dashboard_screen.dart';
import '../onboarding screen/onboarding_screen.dart';

class splash_screen extends StatefulWidget {
  const splash_screen({super.key});

  @override
  State<splash_screen> createState() => _splash_screenState();
}

class _splash_screenState extends State<splash_screen> {
  Future<void> _checkFirstLaunch() async {
    await Future.delayed(const Duration(milliseconds: 2500));

    final prefs = await SharedPreferences.getInstance();
    final hasSeenOnboarding = prefs.getBool('has_seen_onboarding') ?? false;

    if (mounted) {
        Get.off(() => const OnboardingScreen(),
            transition: Transition.fadeIn,
            duration: const Duration(milliseconds: 500));
      }
    //   if (hasSeenOnboarding) {
    //     Get.off(
    //       () => const DashboardScreen(),
    //       transition: Transition.fadeIn,
    //       duration: const Duration(milliseconds: 500),
    //     );
    //   } else {
    //     Get.off(
    //       () => const OnboardingScreen(),
    //       transition: Transition.fadeIn,
    //       duration: const Duration(milliseconds: 500),
    //     );
    //   }
    // }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _checkFirstLaunch();
  }

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final themeController = Get.find<ThemeController>();

    return Scaffold(
      body: ResponsiveContainer(
        child: Stack(
          children: [
            /// Background Image (Responsive)
            Lottie.asset(
              'assets/lottie-images/recording.json',
              width: 250,
              height: 250,
            ),

            /// Progress Indicator
            Positioned(
              bottom: responsive.scale(25),
              left: responsive.width * 0.20 - responsive.scale(25),
              child: SizedBox(
                width: responsive.scale(150),
                height: responsive.scale(30),
                child: Text(
                  "Voice of Silence",
                  style: themeController.themeMode.value == ThemeMode.dark ?TextStyles.font15greyBold : TextStyles.font15blackBold,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
