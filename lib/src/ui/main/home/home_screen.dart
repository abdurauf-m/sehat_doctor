import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sehat_doctor/src/model/card_model.dart';
import 'package:sehat_doctor/src/theme/app_colors.dart';
import 'package:sehat_doctor/src/theme/app_icons.dart';
import 'package:sehat_doctor/src/theme/app_images.dart';
import 'package:sehat_doctor/src/theme/navigators.dart';
import 'package:sehat_doctor/src/ui/main/home/card_details_screen.dart';
import 'package:sehat_doctor/src/ui/main/home/notification_screen.dart';
import 'package:sehat_doctor/src/widget/card_widget.dart';

class HomeScreen extends StatefulWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const HomeScreen({super.key, required this.scaffoldKey});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<CardModel> card = [
    CardModel(isDark: true, isText: true, text: 'Today’s Appointments'),
    CardModel(isDark: false, isText: false),
    CardModel(isDark: false, isText: false),
    CardModel(isDark: false, isText: true, text: 'Tomorrow'),
    CardModel(isDark: false, isText: false),
    CardModel(isDark: false, isText: true, text: '26 FEBRUARY'),
    CardModel(isDark: false, isText: false),
    CardModel(isDark: false, isText: false),
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        appBar(),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16.h),
            child: ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: card.length,
              itemBuilder: (ctx, index) {
                return CardWidget(
                  cardModel: card[index],
                  onTap: () {
                    navigatorPush(
                      context,
                      CardDetailsScreen(
                        cardModel: CardModel(isDark: true, isText: false),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget appBar() {
    return SliverAppBar(
      expandedHeight: 100.h,
      automaticallyImplyLeading: false,
      pinned: true,
      backgroundColor: AppColors.primary,
      surfaceTintColor: AppColors.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32.r)),
      ),
      flexibleSpace: Padding(
        padding: EdgeInsets.only(bottom: 12.h, left: 16.w, right: 16.w),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Builder(
                builder: (context) {
                  return GestureDetector(
                    onTap: () {
                      widget.scaffoldKey.currentState?.openDrawer();
                    },
                    child: CircleAvatar(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(100.r),
                        child: Image.asset(AppImages.doctor, fit: BoxFit.cover),
                      ),
                    ),
                  );
                },
              ),
              GestureDetector(
                onTap: () {
                  navigatorPush(context, NotificationScreen());
                },
                child: Container(
                  width: 44.w,
                  height: 44.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.r),
                    color: AppColors.white.withOpacity(0.1),
                  ),
                  child: Center(
                    child: SvgPicture.asset(AppIcons.notification, width: 30.w),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
