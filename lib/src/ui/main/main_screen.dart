import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sehat_doctor/src/theme/app_colors.dart';
import 'package:sehat_doctor/src/theme/app_icons.dart';
import 'package:sehat_doctor/src/theme/app_images.dart';
import 'package:sehat_doctor/src/theme/app_styles.dart';
import 'package:sehat_doctor/src/theme/navigators.dart';
import 'package:sehat_doctor/src/ui/auth/login_screen.dart';
import 'package:sehat_doctor/src/ui/main/blog/blog_screen.dart';
import 'package:sehat_doctor/src/ui/main/booking/booking_screen.dart';
import 'package:sehat_doctor/src/ui/main/home/home_screen.dart';
import 'package:sehat_doctor/src/ui/main/patients/patients_screen.dart';
import 'package:sehat_doctor/src/utils/cache_services.dart';

import 'home/profile/edit_profile_screen.dart';

class MainScreen extends StatefulWidget {
  final int currentIndex;

  const MainScreen({super.key, this.currentIndex = 0});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late int currentScreen;
  GlobalKey<ScaffoldState> key = GlobalKey<ScaffoldState>();

  late List<Widget> screens;

  @override
  void initState() {
    super.initState();
    currentScreen = widget.currentIndex;

    screens = [
      HomeScreen(scaffoldKey: key),
      BookingScreen(),
      PatientsScreen(),
      BlogScreen(),
    ];
  }

  void onTabTap(int index) {
    setState(() => currentScreen = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: SafeArea(
        child: Drawer(
          elevation: 0,
          backgroundColor: AppColors.white,
          surfaceTintColor: AppColors.white,
          child: Column(
            children: [
              Gap(50.h),
              Container(
                width: 100.w,
                height: 100.h,
                alignment: Alignment.bottomCenter,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.grey.withOpacity(0.7),
                ),
                child: Image.asset(AppImages.doctor, fit: BoxFit.cover),
              ),
              Gap(8.h),
              Text(
                "Dr. Emily Carter",
                style: AppStyles.medium20(AppColors.card),
              ),
              Text("Cardiolog", style: AppStyles.regular16(AppColors.grey)),
              Gap(12.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                width: 1.sw,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  color: Color(0x0A000000),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        navigatorPop(context);

                        navigatorPush(context, EditProfileScreen());
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(Icons.person_outline, size: 30.sp),
                          Gap(10.w),
                          Text(
                            "Edit Profile",
                            style: AppStyles.regular12(AppColors.black),
                          ),
                        ],
                      ),
                    ),
                    Gap(10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,

                      children: [
                        SvgPicture.asset(
                          AppIcons.languageCircle,
                          color: AppColors.black,
                          width: 30.w,
                          height: 30.h,
                        ),
                        Gap(10.w),
                        Text(
                          "Language",
                          style: AppStyles.regular12(AppColors.black),
                        ),
                        Spacer(),
                        RotatedBox(
                          quarterTurns: 45,
                          child: Icon(Icons.chevron_right_outlined),
                        ),
                      ],
                    ),
                    Gap(10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,

                      children: [
                        SvgPicture.asset(
                          AppIcons.customerSupport,
                          color: AppColors.black,
                          width: 30.w,
                          height: 30.h,
                        ),
                        Gap(10.w),
                        Text(
                          "Support",
                          style: AppStyles.regular12(AppColors.black),
                        ),
                      ],
                    ),
                    Gap(10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,

                      children: [
                        SvgPicture.asset(
                          AppIcons.informationSquare,
                          color: AppColors.black,
                          width: 30.w,
                          height: 30.h,
                        ),
                        Gap(10.w),
                        Text(
                          "About application",
                          style: AppStyles.regular12(AppColors.black),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Gap(16.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: GestureDetector(
                  onTap: () async {
                    navigatorPushAndRemoveUntil(context, LoginScreen());
                    await CacheService.removeLogin();
                    await CacheService.removeToken();
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SvgPicture.asset(
                        AppIcons.logout,
                        width: 30.w,
                        height: 30.h,
                      ),
                      Gap(10.w),
                      Text(
                        "Log Out",
                        style: AppStyles.regular12(AppColors.error),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      key: key,
      backgroundColor: AppColors.surfaceLight,
      extendBody: true,
      body: IndexedStack(index: currentScreen, children: screens),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildBottomBar() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 30.h),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
          child: Container(
            height: 74.h,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(24.r),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1.2,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  AppIcons.homeActive,
                  AppIcons.homeUnactive,
                  "Home",
                  0,
                ),
                _buildNavItem(
                  AppIcons.timeActive,
                  AppIcons.timeUnactive,
                  "Booking",
                  1,
                ),
                _buildNavItem(
                  AppIcons.userMultipleActive,
                  AppIcons.userMultipleUnactive,
                  "Patients",
                  2,
                ),
                _buildNavItem(
                  AppIcons.blogActive,
                  AppIcons.blogUnactive,
                  "Blog",
                  3,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    String activeIcon,
    String unActiveIcon,
    String label,
    int index,
  ) {
    bool isSelected = currentScreen == index;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onTabTap(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              isSelected ? activeIcon : unActiveIcon,
              width: 22.w,
              height: 22.h,
            ),
            Gap(6.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? AppColors.primary : Colors.black38,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
