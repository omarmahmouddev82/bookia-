import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/feature/bottom_nav_bar/presentation/ui/bottom_nav_bar_screen.dart';
import 'package:bookia/feature/checkout/presentation/ui/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SubmitScreen extends StatelessWidget {
  const SubmitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8F9),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              const Spacer(flex: 3),
              Image.asset('assets/images/successmark.png'),
              24.verticalSpace,

              Text(
                'Success',
                style: AppTextStyle.dmRegular36.copyWith(
                  color: AppColor.black,
                ),
              ),

              12.verticalSpace,

              Text(
                'Your order will be delivered soon\n!Thank you for choosing our app',
                textAlign: TextAlign.center,
                style: AppTextStyle.dmRegular18.copyWith(
                  color: AppColor.gray60,
                ),
              ),

              40.verticalSpace,

              SubmitOrderButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BottomNavBarScreen(),
                    ),
                    (route) => false,
                  );
                },
                text: 'Back To Home',
              ),

              Spacer(flex: 4),
            ],
          ),
        ),
      ),
    );
  }
}