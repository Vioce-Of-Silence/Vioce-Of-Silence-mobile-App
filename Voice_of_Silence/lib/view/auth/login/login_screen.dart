import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:voice_of_silence/core/resources/color_manager.dart';
import 'package:voice_of_silence/core/resources/styles.dart';
import 'package:voice_of_silence/view/auth/register/register_screen.dart';
import 'package:voice_of_silence/view/dashboard_screen/dashboard_screen.dart';

import '../../../controller/themeController.dart';
import '../../../core/responsive/responsive_helper.dart';
import '../../../core/widget/main_botton.dart';
import '../../../core/widget/main_text_field.dart';
import '../../../core/widget/validators.dart';
import '../forget_password/forget_password_screen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey();
  final f1 = FocusNode();
  final f2 = FocusNode();
  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final themeController = Get.find<ThemeController>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContainer(
            padding: EdgeInsets.all(responsive.scale(20)),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: responsive.scale(120)),

                  /// Title
                  Text(
                    "Login".tr,
                    style:themeController.themeMode.value == ThemeMode.dark? TextStyles.font40WhiteBold : TextStyles.font40BlackBold.copyWith(
                      fontSize: responsive.scaleFontSize(40),
                    ),
                  ),

                  SizedBox(height: responsive.scale(10)),

                  /// Subtitle
                  Text(
                    "Please fill this form to complete login process".tr,
                    style: TextStyles.font15BlackRegular.copyWith(
                      fontSize: responsive.scaleFontSize(15),
                    ),
                  ),

                  SizedBox(height: responsive.scale(20)),

                  /// Email
                  BuildTextField(
                    controller: emailController,
                    focusNode: f1,
                    nextFocus: f2,
                    label: "Email".tr,
                    hint: "Enter your email".tr,
                    textInputType: TextInputType.emailAddress,
                    cursorColor: ColorManager.darkGreen,
                    labelTextStyle: themeController.themeMode.value == ThemeMode.dark? TextStyles.font12BlackLight.copyWith(color: ColorManager.white) : TextStyle(color: Colors.black,),
                    prefixIcon: Icon(
                      Icons.email,
                      size: responsive.scaleIconSize(24),
                    ),
                    validation: AppValidators.validateEmail,
                  ),
                  SizedBox(height: responsive.scale(10),),
                  /// Password
                  BuildTextField(
                    controller: passwordController,
                    focusNode: f2,
                    label: "Password".tr,
                    hint: "Enter your password".tr,
                    cursorColor: ColorManager.darkGreen,
                    labelTextStyle:themeController.themeMode.value == ThemeMode.dark? TextStyles.font12BlackLight.copyWith(color: ColorManager.white) : TextStyle(color:  Colors.black,),
                    textInputType: TextInputType.visiblePassword,
                    prefixIcon: Icon(
                      Icons.password,
                      size: responsive.scaleIconSize(24),
                    ),
                    isObscured: true,
                    suffixIcon: Icon(
                      Icons.remove_red_eye,
                      size: responsive.scaleIconSize(22),
                    ),
                    validation: AppValidators.validatePassword,
                  ),

                  SizedBox(height: responsive.scale(10)),

                  /// Forget password
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Get.to(() => ForgetPasswordScreen());
                      },
                      child: Text(
                        "Forget Password?".tr,
                        style: themeController.themeMode.value == ThemeMode.dark? TextStyles.font12BlackLight.copyWith(color: ColorManager.white) : TextStyles.font12BlackLight.copyWith(
                          fontSize: responsive.scaleFontSize(12),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: responsive.scale(30)),

                  /// Login Button
                  Center(
                    child: SizedBox(
                      width: responsive.getResponsiveValue(
                        mobile: double.infinity,
                        tablet: 350,
                        desktop: 400,
                      ),
                      child: MainAppButton(
                        backgroundColor: ColorManager.darkGreen,
                        text: "Login".tr,
                        textStyle: TextStyles.font14whiteMedium.copyWith(
                          fontSize: responsive.scaleFontSize(14),
                        ),
                        onTap: () {
                         // if(_formKey.currentState!.validate()){
                            Get.offAll(() => DashboardScreen());
                         // }
                        },
                      ),
                    ),
                  ),

                  SizedBox(height: responsive.scale(40)),

                  /// Register
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?".tr,
                        style:themeController.themeMode.value == ThemeMode.dark? TextStyles.font12BlackLight.copyWith(color: ColorManager.white) :TextStyles.font12BlackLight.copyWith(
                          fontSize: responsive.scaleFontSize(12),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Get.offAll(() => RegisterScreen());
                        },
                        child: Text(
                          "Sign Up".tr,
                          style: themeController.themeMode.value == ThemeMode.dark? TextStyles.font12BlackLight.copyWith(color: ColorManager.white): TextStyles.font12BlackBold.copyWith(
                            fontSize: responsive.scaleFontSize(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
