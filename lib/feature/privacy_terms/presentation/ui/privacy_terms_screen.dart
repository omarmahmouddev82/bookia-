import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/core/widgets/arrow_back.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrivacyTermsScreen extends StatelessWidget {
  const PrivacyTermsScreen({super.key});

  // Server issue: no privacy api, static text
  static const List<(String, String)> sections = [
    (
      "Information We Collect",
      "We collect the information you give us when you create an account or place an order, such as your name, email, phone number, and delivery address.",
    ),
    (
      "How We Use It",
      "Your information is used only to manage your account, deliver your orders, and reply to your messages. We never sell your data.",
    ),
    (
      "Orders & Payment",
      "Prices are shown before you place an order. Payment is cash on delivery or with your wallet when the order arrives.",
    ),
    (
      "Your Account",
      "You are responsible for keeping your password safe. You can update your profile or change your password at any time from the Profile screen.",
    ),
    (
      "Changes",
      "We may update these terms from time to time. Using the app after an update means you accept the new terms.",
    ),
    (
      "Contact",
      "If you have any question about these terms, send us a message from Contact Us in your profile.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backGround,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: Column(
            children: [
              28.verticalSpace,
              // title in center => stack
              Stack(
                alignment: Alignment.center,
                children: [
                  Text(
                    "Privacy & Terms",
                    style: AppTextStyle.dmRegular24.copyWith(
                      color: AppColor.black,
                    ),
                  ),
                  const Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: ArrowBack(),
                  ),
                ],
              ),
              24.verticalSpace,
              Expanded(
                child: ListView.separated(
                  itemCount: sections.length,
                  separatorBuilder: (context, index) => 20.verticalSpace,
                  itemBuilder: (context, index) {
                    final (title, body) = sections[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppTextStyle.dmRegular18.copyWith(
                            color: AppColor.black,
                          ),
                        ),
                        8.verticalSpace,
                        Text(
                          body,
                          style: AppTextStyle.dmRegular14.copyWith(
                            color: AppColor.grayColor,
                            height: 1.5,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
