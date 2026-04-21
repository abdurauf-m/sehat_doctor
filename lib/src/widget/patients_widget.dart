import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sehat_doctor/src/model/patients_model.dart';
import 'package:sehat_doctor/src/theme/app_colors.dart';
import 'package:sehat_doctor/src/theme/app_styles.dart';

class PatientsWidget extends StatelessWidget {
  final PatientsModel patientsModel;
  final void Function() onTap;
  const PatientsWidget({
    super.key,
    required this.patientsModel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 1.sw,
        margin: EdgeInsets.only(bottom: 10.h),
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          color: patientsModel.isPatient ? AppColors.primary : AppColors.white,
        ),
        child: Row(
          children: [
            Container(
              width: 44.w,
              height: 44.h,
              decoration: BoxDecoration(shape: BoxShape.circle),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100.r),
                child: Image.asset(patientsModel.image, fit: BoxFit.cover),
              ),
            ),
            Gap(6.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  patientsModel.name,
                  style: AppStyles.medium16(
                    patientsModel.isPatient
                        ? AppColors.white
                        : AppColors.primaryDark,
                  ),
                ),
                Gap(4.h),
                Text(
                  patientsModel.id,
                  style: AppStyles.regular14(
                    patientsModel.isPatient ? AppColors.white : AppColors.black,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
