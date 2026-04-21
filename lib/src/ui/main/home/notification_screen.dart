import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sehat_doctor/src/theme/app_colors.dart';
import 'package:sehat_doctor/src/theme/app_icons.dart';
import 'package:sehat_doctor/src/theme/app_styles.dart';
import 'package:sehat_doctor/src/widget/button_widget.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        title: Text(
          'Notifications',
          style: AppStyles.medium16(AppColors.black),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('New', style: AppStyles.medium16(AppColors.grey)),
              Gap(10.h),
              Container(
                width: 1.sw,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.white,
                ),

                padding: EdgeInsets.all(16.w),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.all(10.w),
                          width: 40.w,
                          height: 40.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100.r),
                            color: Color(0xff137FEC).withOpacity(0.2),
                          ),
                          child: SvgPicture.asset(AppIcons.calendar2),
                        ),
                        Gap(12.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Appointment Confirmed',
                              style: AppStyles.medium16(AppColors.black),
                            ),
                            Gap(2.h),
                            Text(
                              'Malika S. for 2:00 PM',
                              style: AppStyles.regular12(AppColors.grey),
                            ),
                          ],
                        ),
                        Spacer(),
                        Text(
                          '10m ago',
                          style: AppStyles.medium10(AppColors.grey),
                        ),
                      ],
                    ),
                    Gap(12.h),
                    ButtonWidget(
                      buttonText: 'View Details',
                      onTap: () {},
                      height: 36.h,
                    ),
                  ],
                ),
              ),
              Gap(22.h),
              Text('yesterday', style: AppStyles.medium16(AppColors.grey)),
              Gap(10.h),
              Container(
                width: 1.sw,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.white,
                ),
                padding: EdgeInsets.all(16.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.all(10.w),
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100.r),
                        color: Color(0xffF90000).withOpacity(0.2),
                      ),
                      child: SvgPicture.asset(AppIcons.cancelCircle),
                    ),
                    Gap(12.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Booking Cancelled',
                          style: AppStyles.medium16(AppColors.black),
                        ),
                        Gap(2.h),
                        Text(
                          'Sarah J. cancelled for 9:00 AM',
                          style: AppStyles.regular12(AppColors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Gap(10.h),
              Container(
                width: 1.sw,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.white,
                ),

                padding: EdgeInsets.all(16.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.all(10.w),
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100.r),
                        color: Color(0xff137FEC).withOpacity(0.2),
                      ),
                      child: SvgPicture.asset(AppIcons.calendar2),
                    ),
                    Gap(12.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Schedule Updated',
                          style: AppStyles.medium16(AppColors.black),
                        ),
                        Gap(2.h),
                        Text(
                          'Weekly shifts have been updated',
                          style: AppStyles.regular12(AppColors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
