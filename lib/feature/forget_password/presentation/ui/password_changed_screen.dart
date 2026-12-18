import 'package:bookia/core/routes/app_routes.dart';
import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/core/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PasswordChangedScreen extends StatelessWidget {
  const PasswordChangedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              const Spacer(flex: 3),
              Image.asset(
                'assets/images/successmark.png',
                width: 100.w,
                height: 100.w,
              ),
              35.verticalSpace,
              Text(
                'Password Changed!',
                style: AppTextStyle.dmRegular24.copyWith(
                  fontSize: 26.sp,
                  color: AppColor.black,
                ),
              ),
              8.verticalSpace,
              // two lines text
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.w),
                child: Text(
                  'Your password has been changed successfully.',
                  textAlign: TextAlign.center,
                  style: AppTextStyle.dmRegular16.copyWith(
                    fontSize: 15.sp,
                    color: AppColor.grayColor,
                    height: 1.5,
                  ),
                ),
              ),
              40.verticalSpace,
              AppButton(
                title: 'Back to Login',
                // back to login
                onTap: () => Navigator.popUntil(
                  context,
                  (route) => route.settings.name == AppRoutes.loginScreen,
                ),
              ),
              const Spacer(flex: 4),
            ],
          ),
        ),
      ),
    );
  }
}