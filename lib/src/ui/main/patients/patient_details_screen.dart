import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sehat_doctor/src/model/patients_model.dart';
import 'package:sehat_doctor/src/theme/app_colors.dart';
import 'package:sehat_doctor/src/theme/app_icons.dart';
import 'package:sehat_doctor/src/theme/app_styles.dart';
import 'package:sehat_doctor/src/widget/patients_widget.dart';

class PatientDetailsScreen extends StatelessWidget {
  final PatientsModel patientsModel;

  const PatientDetailsScreen({super.key, required this.patientsModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        title: Text(
          'Patient information',
          style: AppStyles.medium16(AppColors.primaryDark),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            children: [
              PatientsWidget(
                patientsModel: PatientsModel(
                  image: patientsModel.image,
                  name: patientsModel.name,
                  id: patientsModel.id,
                  isPatient: true,
                ),
                onTap: () {},
              ),
              Gap(10.h),
              Container(
                padding: EdgeInsets.all(12.w),
                width: 1.sw,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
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
                    Gap(8.h),
                    card(AppIcons.calendar, 'Examination date', '21.22.2026'),
                  ],
                ),
              ),
              Gap(10.h),
              Container(
                padding: EdgeInsets.all(12.w),
                width: 1.sw,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: AppColors.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Patient analyzes',
                      style: AppStyles.medium16(AppColors.primaryDark),
                    ),
                    Gap(16.h),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 4,
                      itemBuilder: (ctx, index) {
                        return Container(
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
                                    style: AppStyles.regular10(AppColors.grey),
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
                        );
                      },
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
