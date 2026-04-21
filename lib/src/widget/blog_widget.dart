import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sehat_doctor/src/theme/app_icons.dart';
import 'package:sehat_doctor/src/theme/app_images.dart';
import 'package:sehat_doctor/src/theme/app_styles.dart';
import 'package:sehat_doctor/src/theme/navigators.dart';
import 'package:sehat_doctor/src/ui/main/blog/blog_details_screen.dart';

import '../theme/app_colors.dart';

class BlogWidget extends StatefulWidget {
  final Function(bool) onMenuStateChange;
  final void Function() onTap;
  final bool isMore;
  const BlogWidget({
    super.key,
    required this.onMenuStateChange,
    required this.onTap,
    this.isMore = true,
  });

  @override
  State<BlogWidget> createState() => _BlogWidgetState();
}

class _BlogWidgetState extends State<BlogWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: EdgeInsets.all(16.w),
        width: 1.sw,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: AppColors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48.w,
                  height: 48.h,
                  decoration: BoxDecoration(shape: BoxShape.circle),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(100.r),
                    child: Image.asset(AppImages.doctor2, fit: BoxFit.cover),
                  ),
                ),
                Gap(12.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dr. Elena Rodriguez',
                      style: AppStyles.medium16(AppColors.primaryDark),
                    ),
                    Text(
                      'Chief of Cardiology',
                      style: AppStyles.regular14(AppColors.grey),
                    ),
                  ],
                ),
                Spacer(),
                widget.isMore
                    ? PopupMenuButton<String>(
                        color: AppColors.white,
                        icon: Icon(Icons.more_vert, color: Colors.black),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        onOpened: () {
                          widget.onMenuStateChange(true);
                        },
                        onSelected: (value) {
                          if (value == 'share') {
                            share();
                          } else if (value == 'edit') {
                            navigatorPush(
                              context,
                              BlogDetailsScreen(isEdit: true),
                            );
                          }
                          widget.onMenuStateChange(false);
                        },
                        onCanceled: () {
                          widget.onMenuStateChange(false);
                        },

                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: 'share',
                            child: Row(
                              children: [
                                SvgPicture.asset(AppIcons.share),
                                Gap(8.w),
                                Text(
                                  'Share',
                                  style: AppStyles.medium12(AppColors.black),
                                ),
                              ],
                            ),
                          ),
                          PopupMenuItem(
                            value: 'edit',
                            child: Row(
                              children: [
                                SvgPicture.asset(AppIcons.edit),
                                Gap(8.w),
                                Text(
                                  'Edit',
                                  style: AppStyles.medium12(AppColors.black),
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    : Icon(Icons.more_vert, color: Colors.black),
              ],
            ),
            Gap(10.h),
            Text('12.03.2026', style: AppStyles.regular12(AppColors.grey)),
            Gap(10.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '''Advancements in Minimally\nInvasive Cardiac Surgery\nand Patient Outcomes''',
                      style: AppStyles.bold16(AppColors.black),
                    ),
                    Gap(5.h),
                    Text(
                      'The shift towards robotic-\nassisted techniques is…',
                      style: AppStyles.regular12(Color(0xff6B6B6B)),
                    ),
                  ],
                ),
                SizedBox(
                  height: 100.h,
                  width: 100.w,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Image.asset(AppImages.status, fit: BoxFit.cover),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void share() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Container(
            width: 1.sw,
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Copy and share link",
                  textAlign: TextAlign.center,
                  style: AppStyles.medium18(AppColors.black),
                ),
                Gap(8.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  width: 1.sw,
                  height: 50.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100.r),
                    color: AppColors.greyUltraLight,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'https://sehatclinicpost1234567',
                        style: AppStyles.regular16(AppColors.backgroundDark),
                      ),
                      Spacer(),
                      GestureDetector(
                        onTap: () async {
                          await Clipboard.setData(
                            const ClipboardData(
                              text: 'https://sehatclinicpost1234567',
                            ),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: AppColors.surfaceLight,
                              content: Text(
                                "Copied to clipboard",
                                style: AppStyles.medium16(
                                  AppColors.primaryDark,
                                ),
                              ),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                        child: SvgPicture.asset(AppIcons.copy),
                      ),
                    ],
                  ),
                ),
                Gap(10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 60.w,
                      height: 60.h,
                      child: Image.asset(AppImages.telegram, fit: BoxFit.cover),
                    ),
                    SizedBox(
                      width: 60.w,
                      height: 60.h,
                      child: Image.asset(
                        AppImages.instagram,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(
                      width: 60.w,
                      height: 60.h,
                      child: Image.asset(AppImages.x, fit: BoxFit.cover),
                    ),
                    SizedBox(
                      width: 60.w,
                      height: 60.h,
                      child: Image.asset(AppImages.whatsapp, fit: BoxFit.cover),
                    ),
                    SizedBox(
                      width: 60.w,
                      height: 60.h,
                      child: Image.asset(AppImages.facebook, fit: BoxFit.cover),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
