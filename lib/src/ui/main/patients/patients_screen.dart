import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sehat_doctor/src/model/patients_model.dart';
import 'package:sehat_doctor/src/theme/app_colors.dart';
import 'package:sehat_doctor/src/theme/app_icons.dart';
import 'package:sehat_doctor/src/theme/app_images.dart';
import 'package:sehat_doctor/src/theme/app_styles.dart';
import 'package:sehat_doctor/src/theme/navigators.dart';
import 'package:sehat_doctor/src/ui/main/patients/patient_details_screen.dart';
import 'package:sehat_doctor/src/widget/patients_widget.dart';

class PatientsScreen extends StatefulWidget {
  const PatientsScreen({super.key});

  @override
  State<PatientsScreen> createState() => _PatientsScreenState();
}

class _PatientsScreenState extends State<PatientsScreen> {
  List<PatientsModel> patients = [
    PatientsModel(
      image: AppImages.client,
      name: 'Michael Thompson',
      id: 'ID: 123445',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123446',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123447',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123448',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123449',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123450',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123446',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123447',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123448',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123449',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123450',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123446',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123447',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123448',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123449',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123450',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123446',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123447',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123448',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123449',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123450',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123446',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123447',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123448',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123449',
    ),
    PatientsModel(
      image: AppImages.client2,
      name: 'Ethan Carter',
      id: 'ID: 123450',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        title: Text(
          'Patients',
          style: AppStyles.medium16(AppColors.primaryDark),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(15.w),
          child: Column(
            children: [
              Container(
                width: 1.sw,
                height: 44.h,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search patients",
                    border: InputBorder.none,
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(8.r),
                      child: SvgPicture.asset(AppIcons.search),
                    ),
                  ),
                ),
              ),
              Gap(10.h),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: patients.length,
                itemBuilder: (ctx, index) {
                  return PatientsWidget(
                    patientsModel: patients[index],
                    onTap: () {
                      navigatorPush(
                        context,
                        PatientDetailsScreen(patientsModel: patients[index]),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
