import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:sehat_doctor/src/theme/app_colors.dart';
import 'package:sehat_doctor/src/theme/app_styles.dart';
import 'package:sehat_doctor/src/theme/navigators.dart';
import 'package:sehat_doctor/src/ui/main/main_screen.dart';
import 'package:sehat_doctor/src/utils/cache_services.dart';
import 'package:sehat_doctor/src/widget/button_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController controllerPhone = TextEditingController();
  TextEditingController controllerPassword = TextEditingController();
  bool isFull = false;
  bool obscureText = true;
  var maskFormatter = MaskTextInputFormatter(
    mask: '+998 ## ### ## ##',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );
  void checkFields() {
    setState(() {
      isFull =
          controllerPhone.text.length == 17 &&
          controllerPassword.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: AppColors.surfaceLight, elevation: 0),
      backgroundColor: AppColors.surfaceLight,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome back, Doctor",
                    style: AppStyles.medium18(AppColors.primaryDark),
                  ),
                  Gap(4.h),
                  Text(
                    "Sign in to manage your appointments and patients",
                    style: AppStyles.regular16(AppColors.grey),
                  ),
                  Gap(20.h),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Phone number",
                          style: AppStyles.medium14(AppColors.primaryDark),
                        ),
                        TextSpan(
                          text: " *",
                          style: AppStyles.medium14(AppColors.error),
                        ),
                      ],
                    ),
                  ),
                  Gap(8.h),
                  TextField(
                    controller: controllerPhone,
                    inputFormatters: [maskFormatter],
                    keyboardType: TextInputType.phone,
                    onChanged: (val) {
                      checkFields();
                    },
                    style: AppStyles.medium14(AppColors.primaryDark),
                    decoration: InputDecoration(
                      hintText: "+998 _ _  _ _ _  _ _  _ _",
                      hintStyle: AppStyles.regular16(
                        AppColors.grey.withOpacity(0.5),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 14.h,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      // Borderlar dizayni
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.r),
                        borderSide: BorderSide(color: Color(0xffE2E8F0)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.r),
                        borderSide: BorderSide(
                          color: AppColors.primary,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  Gap(16.h),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Password",
                          style: AppStyles.medium14(AppColors.primaryDark),
                        ),
                        TextSpan(
                          text: " *",
                          style: AppStyles.medium14(AppColors.error),
                        ),
                      ],
                    ),
                  ),
                  Gap(8.h),
                  TextField(
                    controller: controllerPassword,
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: obscureText,
                    onChanged: (val) {
                      checkFields();
                    },
                    style: AppStyles.medium14(AppColors.primaryDark),
                    decoration: InputDecoration(
                      hintText: "Parolni kiriting",
                      hintStyle: AppStyles.regular16(
                        AppColors.grey.withOpacity(0.5),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 14.h,
                      ),
                      suffixIcon: GestureDetector(
                        onTap: () {
                          setState(() {
                            obscureText = !obscureText;
                          });
                        },
                        child: Icon(
                          obscureText ? Icons.visibility : Icons.visibility_off,
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.r),
                        borderSide: BorderSide(color: Color(0xffE2E8F0)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.r),
                        borderSide: BorderSide(
                          color: AppColors.primary,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Gap(16.h),
          ButtonWidget(
            isActive: isFull,
            buttonText: "Continue",
            onTap: () {
              String fullNumber = maskFormatter.getUnmaskedText();
              CacheService.saveToken('qwert');
              CacheService.saveLogin(true);
              navigatorPushAndRemoveUntil(context, MainScreen());
            },
          ),
          Gap(34.h),
        ],
      ),
    );
  }
}
