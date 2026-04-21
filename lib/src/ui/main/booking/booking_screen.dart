import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sehat_doctor/src/model/card_model.dart';
import 'package:sehat_doctor/src/theme/app_colors.dart';
import 'package:sehat_doctor/src/theme/app_styles.dart';
import 'package:sehat_doctor/src/theme/navigators.dart';
import 'package:sehat_doctor/src/ui/main/home/card_details_screen.dart';
import 'package:sehat_doctor/src/widget/card_widget.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        title: Text(
          'Bookings',
          style: AppStyles.medium16(AppColors.primaryDark),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(14.w),

        child: Column(
          children: [
            Container(
              height: 45.h,
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.greySoft,
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Stack(
                children: [
                  AnimatedAlign(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    alignment: selectedIndex == 0
                        ? Alignment.centerLeft
                        : Alignment.centerRight,
                    child: Container(
                      width: (1.sw - 28) / 2,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() => selectedIndex = 0);
                          },
                          child: Center(
                            child: Text(
                              "Upcoming",
                              style: AppStyles.bold16(
                                selectedIndex == 0
                                    ? AppColors.primary
                                    : AppColors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() => selectedIndex = 1);
                          },
                          child: Center(
                            child: Text(
                              "History",
                              style: AppStyles.bold16(
                                selectedIndex == 1
                                    ? AppColors.primary
                                    : AppColors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Gap(16.h),
            Expanded(
              child: IndexedStack(
                index: selectedIndex,
                children: [upcoming(), history()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget upcoming() {
    List<CardModel> card = [
      CardModel(isDark: true, isText: true, text: 'Today — FEB 21'),
      CardModel(isDark: false, isText: false),
      CardModel(isDark: false, isText: false),
      CardModel(
        isDark: false,
        isText: true,
        text: 'Tomorrow — FEB 22 | Sunday',
      ),
      CardModel(isDark: false, isText: false),
      CardModel(isDark: false, isText: true, text: 'FEB 23 | Monday'),
      CardModel(isDark: false, isText: false),
    ];
    return ListView.builder(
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
    );
  }

  Widget history() {
    List<CardModel> card = [
      CardModel(isDark: true, isText: true, text: 'Today — FEB 21'),
      CardModel(isDark: false, isText: false),
      CardModel(isDark: false, isText: false),
      CardModel(
        isDark: false,
        isText: true,
        text: 'Tomorrow — FEB 22 | Sunday',
      ),
      CardModel(isDark: false, isText: false),
      CardModel(isDark: false, isText: true, text: 'FEB 23 | Monday'),
      CardModel(isDark: false, isText: false),
    ];
    return ListView.builder(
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
    );
  }
}
