import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import '../../core/resources/color_manager.dart';
import '../../core/responsive/responsive_helper.dart';
import '../history_screen/history_screen.dart';
import '../home_screen/home_screen.dart';
import '../notifications_screen/notifications_screen.dart';
import '../profile_screen/profile_Screen.dart';
import '../settings_screen/settings_screen.dart';
import '../translation_screen/translation_screen.dart';

/// Dashboard with Bottom Navigation
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final RxInt _currentIndex = 0.obs;

  // Bottom navigation screens
  final List<Widget> _screens = [
    const HomeScreen(),
    TranslationScreen(),
    HistoryScreen(),
    SettingsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;

    return Obx(
      () => Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          elevation: 0,
          surfaceTintColor: ColorManager.black,
          title: Lottie.asset(
            "assets/lottie-images/recording.json",
            width: responsive.scale(50),
            height: responsive.scale(50),
            //animate: false,
            fit: BoxFit.contain,
            delegates: LottieDelegates(
              values: [
                ValueDelegate.color(const ['**'], value: ColorManager.white),
              ],
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: Icon(Icons.notifications, color: ColorManager.white),
              onPressed: () {
                Get.to(NotificationsScreen());
              },
            ),
          ],
        ),
        body: _screens[_currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex.value,
          onTap: (value) => _currentIndex.value = value,
          type: BottomNavigationBarType.fixed,
          items:  [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home".tr),
            BottomNavigationBarItem(
              icon: Icon(Icons.translate),
              label: "Translate".tr,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history),
              label: "History".tr,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "Settings".tr,
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile".tr),
          ],
        ),
      ),
    );
  }
}
