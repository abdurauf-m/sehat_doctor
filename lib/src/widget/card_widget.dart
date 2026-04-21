import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sehat_doctor/src/model/card_model.dart';
import 'package:sehat_doctor/src/theme/app_colors.dart';
import 'package:sehat_doctor/src/theme/app_icons.dart';
import 'package:sehat_doctor/src/theme/app_images.dart';
import 'package:sehat_doctor/src/theme/app_styles.dart';

class CardWidget extends StatelessWidget {
  final CardModel cardModel;
  final void Function() onTap;

  const CardWidget({super.key, required this.cardModel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return cardModel.isText
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                cardModel.text,
                style: AppStyles.medium18(AppColors.primaryDark),
              ),
              Gap(10.h),
              r(),
            ],
          )
        : r();
  }

  Widget r() {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 6.h),
        padding: EdgeInsets.all(8.w),
        width: 1.sw,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          color: cardModel.isDark ? AppColors.primary : AppColors.white,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44.w,
              height: 44.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100.r),
                child: Image.asset(AppImages.client, fit: BoxFit.cover),
              ),
            ),
            Gap(8.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'John Parker',
                  style: AppStyles.medium16(
                    cardModel.isDark ? AppColors.white : AppColors.black,
                  ),
                ),
                Gap(4.h),
                Text(
                  'ID: 123445',
                  style: AppStyles.regular14(
                    cardModel.isDark ? AppColors.white : AppColors.black,
                  ),
                ),
              ],
            ),
            Spacer(),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              width: 109.w,
              decoration: cardModel.isDark
                  ? BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      color: AppColors.white.withOpacity(0.2),
                      border: Border.all(
                        style: BorderStyle.solid,
                        width: 1.w,
                        color: AppColors.white.withOpacity(0.2),
                      ),
                    )
                  : BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      color: Color(0xffF5F5F5),
                      border: Border.all(
                        style: BorderStyle.solid,
                        width: 1.w,
                        color: AppColors.white.withOpacity(0.2),
                      ),
                    ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppIcons.clock,
                        color: cardModel.isDark
                            ? AppColors.white
                            : AppColors.primary,
                      ),
                      Gap(4.w),
                      Text(
                        'TIME',
                        style: AppStyles.regular12(
                          cardModel.isDark
                              ? AppColors.white
                              : AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  Gap(4.h),
                  Text(
                    '09:30 AM',
                    style: AppStyles.medium16(
                      cardModel.isDark ? AppColors.white : AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
