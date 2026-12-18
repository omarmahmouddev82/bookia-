import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/core/widgets/arrow_back.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ForgetPasswordHeader extends StatelessWidget {
  const ForgetPasswordHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ArrowBack(),
        24.verticalSpace,
        Text(title, style: AppTextStyle.dmRegular30),
        10.verticalSpace,
        Text(
          subtitle,
          style: AppTextStyle.dmRegular16.copyWith(
            color: AppColor.grayColor,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
