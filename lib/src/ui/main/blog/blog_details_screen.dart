import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sehat_doctor/src/theme/app_colors.dart';
import 'package:sehat_doctor/src/theme/app_icons.dart';
import 'package:sehat_doctor/src/theme/app_images.dart';
import 'package:sehat_doctor/src/theme/app_styles.dart';
import 'package:sehat_doctor/src/theme/navigators.dart';
import 'package:sehat_doctor/src/widget/blog_widget.dart';

class BlogDetailsScreen extends StatefulWidget {
  final bool isEdit;
  const BlogDetailsScreen({super.key, required this.isEdit});

  @override
  State<BlogDetailsScreen> createState() => _BlogDetailsScreenState();
}

class _BlogDetailsScreenState extends State<BlogDetailsScreen> {
  late TextEditingController controllerTitle;
  late TextEditingController controllerSubTitle;
  @override
  void initState() {
    super.initState();
    controllerTitle = TextEditingController();
    controllerSubTitle = TextEditingController();
    controllerTitle.text =
        'Modern Cardiology Advancements: Beyond the Stethoscope';
    controllerSubTitle.text =
        '''Exploring the latest breakthroughs in non-invasive heart surgery, digital monitoring, and the future of preventative cardiac care.
For decades, major heart surgeries required large incisions and lengthy recovery periods. However, the landscape of cardiology is undergoing a seismic shift. New robotic-assisted techniques and catheter-based interventions are making procedures safer and faster than ever before.
For decades, major heart surgeries required large incisions and lengthy recovery periods. However, the landscape of cardiology is undergoing a seismic shift. New robotic-assisted techniques and catheter-based interventions are making procedures safer and faster than ever before.
For decades, major heart surgeries required large incisions and lengthy recovery periods. ''';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Image.asset(
                  AppImages.background,
                  width: 1.sw,
                  height: 233.h,
                  fit: BoxFit.cover,
                ),
                widget.isEdit
                    ? Positioned(
                        top: -0,
                        child: GestureDetector(
                          onTap: () {
                            navigatorPop(context);
                          },
                          child: Container(
                            margin: EdgeInsets.only(top: 10.h, left: 10.w),
                            width: 40.w,
                            height: 36.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100.r),
                              color: AppColors.white.withOpacity(0.8),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'Edit',
                              style: AppStyles.regular12(AppColors.black),
                            ),
                          ),
                        ),
                      )
                    : Positioned(
                        top: -0,
                        child: Padding(
                          padding: EdgeInsets.only(top: 10.h, left: 10.w),

                          child: GestureDetector(
                            onTap: () {
                              navigatorPop(context);
                            },
                            child: Icon(
                              size: 40.h,
                              Icons.chevron_left_outlined,
                            ),
                          ),
                        ),
                      ),
                widget.isEdit
                    ? Positioned(
                        bottom: -650.h,
                        left: 0,
                        right: 0,
                        child: Container(
                          width: 1.sw,
                          height: 670.h,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 20.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(20.r),
                            ),
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextField(
                                  maxLines: null,
                                  controller: controllerTitle,
                                  style: AppStyles.medium24(AppColors.black),
                                  decoration: InputDecoration(
                                    hintText: "Title",
                                    hintStyle: AppStyles.medium24(
                                      AppColors.grey2,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                                Gap(20.h),
                                TextField(
                                  maxLines: null,
                                  style: AppStyles.regular16(AppColors.grey2),
                                  controller: controllerSubTitle,
                                  decoration: InputDecoration(
                                    hintText: "Subtitle",
                                    hintStyle: AppStyles.regular16(
                                      AppColors.grey2,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    : Positioned(
                        bottom: -650.h,
                        left: 0,
                        right: 0,
                        child: Container(
                          width: 1.sw,
                          height: 670.h,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 20.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(20.r),
                            ),
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Modern Cardiology Advancements: Beyond the Stethoscope',
                                  style: AppStyles.medium24(
                                    AppColors.primaryDark,
                                  ),
                                ),
                                Gap(20.h),
                                Container(
                                  padding: EdgeInsets.all(10.w),
                                  width: 1.sw,
                                  height: 64.h,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16.r),
                                    color: AppColors.white,
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 44.w,
                                        height: 44.h,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            100.r,
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            100.r,
                                          ),
                                          child: Image.asset(
                                            AppImages.doctor3,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Gap(8.w),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Dr. Noah Thomson',
                                            style: AppStyles.medium14(
                                              AppColors.primaryDark,
                                            ),
                                          ),
                                          Text(
                                            'Dentist',
                                            style: AppStyles.regular12(
                                              AppColors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Gap(20.h),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                            'Exploring the latest breakthroughs in non-invasive heart surgery, digital monitoring, and the future of preventative cardiac care.',
                                        style: AppStyles.regular16(
                                          AppColors.grey,
                                        ),
                                      ),
                                      TextSpan(
                                        text:
                                            '\n\n\n For decades, major heart surgeries required large incisions and lengthy recovery periods. However, the landscape of cardiology is undergoing a seismic shift. New robotic-assisted techniques and catheter-based interventions are making procedures safer and faster than ever before.',
                                        style: AppStyles.regular16(
                                          AppColors.grey,
                                        ),
                                      ),
                                      TextSpan(
                                        text:
                                            '\n\n\n For decades, major heart surgeries required large incisions and lengthy recovery periods. However, the landscape of cardiology is undergoing a seismic shift. New robotic-assisted techniques and catheter-based interventions are making procedures safer and faster than ever before.',
                                        style: AppStyles.regular16(
                                          AppColors.grey,
                                        ),
                                      ),
                                      TextSpan(
                                        text:
                                            '\n\n\n For decades, major heart surgeries required large incisions and lengthy recovery periods. ',
                                        style: AppStyles.regular16(
                                          AppColors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
              ],
            ),
            Gap(634.h),
            widget.isEdit
                ? _buildToolbar()
                : Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Recommended for you',
                          style: AppStyles.bold18(AppColors.primaryDark),
                        ),
                        Gap(8.h),
                        BlogWidget(
                          onMenuStateChange: (value) {},
                          onTap: () {},
                          isMore: false,
                        ),
                      ],
                    ),
                  ),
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
