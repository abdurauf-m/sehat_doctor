import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sehat_doctor/src/theme/app_colors.dart';
import 'package:sehat_doctor/src/theme/app_icons.dart';
import 'package:sehat_doctor/src/theme/app_styles.dart';
import 'package:sehat_doctor/src/theme/navigators.dart';

class AddBlogScreen extends StatefulWidget {
  const AddBlogScreen({super.key});

  @override
  State<AddBlogScreen> createState() => _AddBlogScreenState();
}

class _AddBlogScreenState extends State<AddBlogScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.surfaceLight,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        title: Text('Write', style: AppStyles.medium16(AppColors.primaryDark)),
        actions: [
          GestureDetector(
            onTap: () {
              navigatorPopUntil(context);
            },
            child: Container(
              width: 81.w,
              height: 35.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100.r),
                color: AppColors.primary,
              ),
              alignment: Alignment.center,
              child: Text(
                'Publish',
                style: AppStyles.medium16(AppColors.white),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        margin: EdgeInsets.all(10.w),
        padding: EdgeInsets.all(32.w),
        width: 1.sw,
        height: 672.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: AppColors.white,
        ),
        child: Column(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    style: AppStyles.bold36(AppColors.black),
                    decoration: InputDecoration(
                      hintText: "Title",
                      hintStyle: AppStyles.bold36(AppColors.grey2),
                      border: InputBorder.none,
                    ),
                  ),
                  TextField(
                    style: AppStyles.regular18(AppColors.black),
                    decoration: InputDecoration(
                      hintText: "Subtitle...",
                      hintStyle: AppStyles.regular18(AppColors.grey2),
                      border: InputBorder.none,
                    ),
                  ),
                  TextField(
                    style: AppStyles.regular16(AppColors.black),

                    maxLines: null,
                    decoration: InputDecoration(
                      hintStyle: AppStyles.regular16(AppColors.grey2),
                      hintText: "Tell your story...",
                      border: InputBorder.none,
                    ),
                  ),
                ],
              ),
            ),
            _buildToolbar(),
          ],
        ),
      ),
    );
  }

  Widget _buildToolbar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(9999.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          i(AppIcons.b),
          i(AppIcons.i),
          divider(),
          i(AppIcons.link),
          i(AppIcons.a99),
          divider(),
          i(AppIcons.circleMore),
          i(AppIcons.numberMore),
          divider(),
          i(AppIcons.galary2),
          i(AppIcons.video),
        ],
      ),
    );
  }

  Widget divider() {
    return Container(
      margin: EdgeInsets.only(right: 10.w),
      width: 1.w,
      height: 24.h,
      color: AppColors.border,
    );
  }

  Widget i(String icon) {
    return Row(children: [SvgPicture.asset(icon), Gap(10.w)]);
  }
}
