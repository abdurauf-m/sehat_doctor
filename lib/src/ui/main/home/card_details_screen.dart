import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sehat_doctor/src/model/card_model.dart';
import 'package:sehat_doctor/src/theme/app_colors.dart';
import 'package:sehat_doctor/src/theme/app_icons.dart';
import 'package:sehat_doctor/src/theme/app_styles.dart';
import 'package:sehat_doctor/src/theme/navigators.dart';
import 'package:sehat_doctor/src/widget/card_widget.dart';

class CardDetailsScreen extends StatefulWidget {
  final CardModel cardModel;

  const CardDetailsScreen({super.key, required this.cardModel});

  @override
  State<CardDetailsScreen> createState() => _CardDetailsScreenState();
}

class _CardDetailsScreenState extends State<CardDetailsScreen> {
  bool isUpload = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        title: Text(
          'Information about the patient',
          style: AppStyles.medium16(AppColors.primaryDark),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            children: [
              CardWidget(cardModel: widget.cardModel, onTap: () {}),
              Gap(12.h),
              Container(
                padding: EdgeInsets.all(12.w),
                width: 1.sw,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  color: AppColors.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Patient information',
                      style: AppStyles.medium16(AppColors.primaryDark),
                    ),
                    Gap(16.h),
                    card(AppIcons.user, 'Name', 'Someone'),
                    Gap(8.h),
                    card(AppIcons.calendar, 'Birthday', '21.22.1998'),
                    Gap(8.h),
                    card(AppIcons.call, 'Phone number', '+998 91 234 56 78'),
                  ],
                ),
              ),
              Gap(12.h),
              Container(
                padding: EdgeInsets.all(12.w),
                width: 1.sw,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  color: AppColors.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Upload diagnostic file',
                      style: AppStyles.medium16(AppColors.primaryDark),
                    ),
                    Gap(12.h),
                    Container(
                      width: 1.sw,
                      height: 160.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        color: AppColors.white,
                        border: Border.all(color: AppColors.border),
                      ),
                      alignment: Alignment.center,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isUpload = !isUpload;
                          });
                        },
                        child: Container(
                          width: 100.w,
                          height: 36.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                            color: AppColors.error,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(AppIcons.upload),
                              Gap(8.w),
                              Text(
                                'Upload',
                                style: AppStyles.medium16(AppColors.white),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    ?isUpload ? Gap(10.h) : null,
                    ?isUpload
                        ? Container(
                            padding: EdgeInsets.all(10.w),
                            width: 1.sw,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              color: AppColors.white,
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(8.w),
                                  width: 36.w,
                                  height: 36.h,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.r),
                                    color: Color(0xffEFF6FF),
                                  ),
                                  child: SvgPicture.asset(AppIcons.galary),
                                ),
                                Gap(6.w),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Chest_Xray_Scan.jpg',
                                      style: AppStyles.medium12(
                                        AppColors.primaryDark,
                                      ),
                                    ),
                                    Gap(5.h),
                                    Text(
                                      '4.5 MB',
                                      style: AppStyles.regular10(
                                        AppColors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                                Spacer(),
                                Text(
                                  '21.22.2026',
                                  style: AppStyles.regular12(AppColors.grey),
                                ),
                              ],
                            ),
                          )
                        : null,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomSheet: BottomSheet(
        onClosing: () {},
        builder: (ctx) {
          return Padding(
            padding: EdgeInsets.only(bottom: 12.h, left: 10.w),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: cancel,
                    child: Container(
                      width: 1.sw,
                      height: 50.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        color: Color(0xffE6E6E6),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Mark as No-show',
                        style: AppStyles.regular14(AppColors.error),
                      ),
                    ),
                  ),
                ),
                Gap(6.w),
                Expanded(
                  child: Container(
                    width: 1.sw,
                    height: 50.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      color: AppColors.primary,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'Complete consultation',
                      style: AppStyles.regular14(AppColors.white),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void cancel() {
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
                Container(
                  width: 60.w,
                  height: 60.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100.r),
                    color: const Color(0xffFFF0F1),
                  ),
                  padding: EdgeInsets.all(16.w),
                  child: SvgPicture.asset(AppIcons.undow),
                ),

                SizedBox(height: 12.h),

                Text(
                  "Are you sure you want to cancel the queue?",
                  textAlign: TextAlign.center,
                  style: AppStyles.regular18(AppColors.black),
                ),

                SizedBox(height: 20.h),

                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          height: 50.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xffF1F5F9),
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          child: Text(
                            'No',
                            style: AppStyles.regular18(AppColors.primaryDark),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(width: 10.w),

                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          navigatorPopUntil(context);
                        },
                        child: Container(
                          height: 50.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.96),
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          child: Text(
                            'Yes',
                            style: AppStyles.regular18(AppColors.white),
                          ),
                        ),
                      ),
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

  Widget card(String image, String name, String title) {
    return Container(
      padding: EdgeInsets.all(8.w),
      width: 1.sw,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: AppColors.black.withOpacity(0.1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(image),
          Gap(8.w),
          Text(name, style: AppStyles.regular14(AppColors.grey)),
          Spacer(),
          Text(title, style: AppStyles.medium16(AppColors.black)),
        ],
      ),
    );
  }
}
