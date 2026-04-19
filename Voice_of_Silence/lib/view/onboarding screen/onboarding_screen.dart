import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:voice_of_silence/view/auth/login/login_screen.dart';
import '../../core/resources/assets_manager.dart';
import '../../core/resources/color_manager.dart';
import '../../core/resources/styles.dart';
import '../../core/responsive/responsive_helper.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'onboarding_title_1'.tr,
      description: 'onboarding_desc_1'.tr,
      image: ImageAssets.onBoarding1,
    ),
    OnboardingPage(
      title: 'onboarding_title_2'.tr,
      description: 'onboarding_desc_2'.tr,
      image: ImageAssets.onBoarding2,
    ),
    OnboardingPage(
      title: 'onboarding_title_3'.tr,
      description: 'onboarding_desc_3'.tr,
      image: ImageAssets.onBoarding3,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('has_seen_onboarding', true);

    Get.off(() => LoginScreen(),
        transition: Transition.rightToLeft,
        duration: const Duration(milliseconds: 300));
  }

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;

    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
            },
            itemCount: _pages.length,
            itemBuilder: (context, index) {
              return _buildPage(_pages[index], responsive);
            },
          ),
          Positioned(
            top: responsive.scale(70),
            left: 0,
            right: 0,
            child: Center(
              child: SmoothPageIndicator(
                controller: _pageController,
                count: _pages.length,
                effect: ExpandingDotsEffect(
                  activeDotColor: ColorManager.darkGreen,
                  dotColor: Colors.grey,
                  dotHeight: responsive.scale(15),
                  dotWidth: responsive.scale(19),
                  spacing: responsive.scale(12),
                  expansionFactor: 2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(OnboardingPage page, ResponsiveHelper responsive) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight;
        final width = constraints.maxWidth;

        return Stack(
          fit: StackFit.expand,
          children: [
            Lottie.asset(page.image),

            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withOpacity(0.6),
                    Colors.transparent,
                  ],
                ),
              ),
            ),

            Positioned(
              bottom: height * 0.28,
              left: width * 0.07,
              right: width * 0.06,
              child: Text(
                page.title,
                style: TextStyles.font45whiteRegular.copyWith(
                  fontSize: responsive.scaleFontSize(45),
                ),
              ),
            ),

            Positioned(
              bottom: height * 0.17,
              left: width * 0.06,
              right: width * 0.06,
              child: Text(
                page.description,
                style: TextStyle(
                  fontSize: responsive.scaleFontSize(width * 0.04),
                  color: Colors.white70,
                  height: 1.4,
                ),
              ),
            ),

            Positioned(
              bottom: height * 0.08,
              left: width * 0.06,
              right: width * 0.06,
              child: ElevatedButton(
                onPressed: () {
                  if (_currentPage < _pages.length - 1) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  } else {
                    _completeOnboarding();
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                      vertical: responsive.scale(height * 0.02)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                        responsive.scale(12)),
                  ),
                  backgroundColor: ColorManager.darkGreen,
                ),
                child: _currentPage < _pages.length - 1
                    ? Padding(
                  padding: EdgeInsets.only(
                      left: responsive.scale(10),
                      right: responsive.scale(15)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Next'.tr,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: responsive.scaleFontSize(16),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),
                      Icon(Icons.arrow_forward, color: Colors.white),
                    ],
                  ),
                )
                    : Center(
                  child: Text('Get Started'.tr,
                      style: TextStyles.font14whiteMedium.copyWith(
                          fontSize:
                          responsive.scaleFontSize(14))),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class OnboardingPage {
  final String title;
  final String description;
  final String image;

  OnboardingPage({
    required this.title,
    required this.description,
    required this.image,
  });
}
