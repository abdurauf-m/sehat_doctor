import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sehat_doctor/src/theme/app_colors.dart';
import 'package:sehat_doctor/src/theme/app_styles.dart';
import 'package:sehat_doctor/src/theme/navigators.dart';
import 'package:sehat_doctor/src/ui/main/blog/blog_details_screen.dart';
import 'package:sehat_doctor/src/widget/blog_widget.dart';

import 'add_blog_screen.dart';

class BlogScreen extends StatefulWidget {
  const BlogScreen({super.key});

  @override
  State<BlogScreen> createState() => _BlogScreenState();
}

class _BlogScreenState extends State<BlogScreen> {
  bool isActive = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        title: Text(
          isActive ? 'Blog' : 'Your blog',
          style: AppStyles.medium16(AppColors.primaryDark),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(10.w),
        child: ListView.builder(
          itemBuilder: (ctx, index) {
            return BlogWidget(
              onMenuStateChange: (value) {
                setState(() {
                  isActive = value;
                });
              },
              onTap: () {
                navigatorPush(context, BlogDetailsScreen(isEdit: false));
              },
            );
          },
        ),
      ),
      floatingActionButton: isActive
          ? null
          : Padding(
              padding: EdgeInsetsGeometry.only(bottom: 100.h),
              child: FloatingActionButton(
                backgroundColor: AppColors.primary,
                onPressed: () {
                  navigatorPush(context, AddBlogScreen());
                },
                shape: const CircleBorder(),
                child: Icon(Icons.add, color: AppColors.white),
              ),
            ),
    );
  }
}
