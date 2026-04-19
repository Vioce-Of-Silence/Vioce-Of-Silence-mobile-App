import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:voice_of_silence/core/resources/color_manager.dart';
import 'package:voice_of_silence/core/resources/styles.dart';
import 'package:voice_of_silence/view/auth/login/login_screen.dart';
import '../../../controller/themeController.dart';
import '../../../core/responsive/responsive_helper.dart';
import '../../../core/widget/main_botton.dart';
import '../../../core/widget/main_text_field.dart';
import '../../../core/widget/validators.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey();

  final f1 = FocusNode();
  final f2 = FocusNode();
  final f3 = FocusNode();
  final f4 = FocusNode();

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
                  SizedBox(height: responsive.scale(50)),

                  /// Title
                  Text(
                    "Register".tr,
                    style:themeController.themeMode.value == ThemeMode.dark? TextStyles.font40WhiteBold : TextStyles.font40BlackBold.copyWith(
                      fontSize: responsive.scaleFontSize(40),
                    ),
                  ),

                  SizedBox(height: responsive.scale(10)),

                  /// Subtitle
                  Text(
                    "Please enter a form to continue the register".tr,
                    style: TextStyles.font15BlackRegular.copyWith(
                      fontSize: responsive.scaleFontSize(15),
                    ),
                  ),

                  SizedBox(height: responsive.scale(20)),

                  /// Name
                  BuildTextField(
                    controller: nameController,
                    focusNode: f1,
                    nextFocus: f2,
                    label: "Name".tr,
                    hint: "Enter your name".tr,
                    cursorColor: ColorManager.darkGreen,
                    labelTextStyle: themeController.themeMode.value == ThemeMode.dark? TextStyles.font12BlackLight.copyWith(color: ColorManager.white) : TextStyle(color: Colors.black,),
                    textInputType: TextInputType.name,
                    prefixIcon: Icon(
                      Icons.person,
                      size: responsive.scaleIconSize(24),
                    ),
                  ),
                  SizedBox(height: responsive.scale(10),),
                  /// Email
                  BuildTextField(
                    controller: emailController,
                    focusNode: f2,
                    nextFocus: f3,
                    label: "Email".tr,
                    hint: "Enter your email".tr,
                    cursorColor: ColorManager.darkGreen,
                    labelTextStyle:themeController.themeMode.value == ThemeMode.dark? TextStyles.font12BlackLight.copyWith(color: ColorManager.white) : TextStyle(color: Colors.black,),
                    textInputType: TextInputType.emailAddress,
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
                    focusNode: f3,
                    nextFocus: f4,
                    label: "Password".tr,
                    hint: "Enter your password".tr,
                    cursorColor: ColorManager.darkGreen,
                    labelTextStyle:themeController.themeMode.value == ThemeMode.dark? TextStyles.font12BlackLight.copyWith(color: ColorManager.white) : TextStyle(color: Colors.black,),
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
                  SizedBox(height: responsive.scale(10),),
                  /// Confirm Password
                  BuildTextField(
                    controller: confirmPasswordController,
                    focusNode: f4,
                    label: "Confirm Password".tr,
                    hint: "Confirm password".tr,
                    cursorColor: ColorManager.darkGreen,
                    labelTextStyle:themeController.themeMode.value == ThemeMode.dark? TextStyles.font12BlackLight.copyWith(color: ColorManager.white) : TextStyle(color: Colors.black,),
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

                  SizedBox(height: responsive.scale(40)),

                  /// Create Account Button
                  Center(
                    child: SizedBox(
                      width: responsive.getResponsiveValue(
                        mobile: double.infinity,
                        tablet: 350,
                        desktop: 400,
                      ),
                      child: MainAppButton(
                        backgroundColor: ColorManager.darkGreen,
                        text: "Create Account".tr,
                        textStyle: TextStyles.font14whiteMedium.copyWith(
                          fontSize: responsive.scaleFontSize(14),
                        ),
                        onTap: () {
                          if(_formKey.currentState!.validate()){
                            Get.offAll(() => LoginScreen());
                          }
                        },
                      ),
                    ),
                  ),

                  SizedBox(height: responsive.scale(40)),

                  /// Login redirect
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account?".tr,
                        style:themeController.themeMode.value == ThemeMode.dark? TextStyles.font12BlackLight.copyWith(color: ColorManager.white): TextStyles.font12BlackLight.copyWith(
                          fontSize: responsive.scaleFontSize(12),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                            Get.offAll(() => LoginScreen());
                        },
                        child: Text(
                          "Log in".tr,
                          style: themeController.themeMode.value == ThemeMode.dark? TextStyles.font12BlackLight.copyWith(color: ColorManager.white) :TextStyles.font12BlackBold.copyWith(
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
