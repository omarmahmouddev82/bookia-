import 'package:bookia/core/theme/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ArrowBack extends StatelessWidget {
  const ArrowBack({super.key, this.onTap});

  // default pops screen
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () => Navigator.pop(context),
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        width: 41.w,
        height: 41.h,
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColor.outlineGray),
        ),
        child: Icon(
          Icons.arrow_back_ios_new,
          size: 18.r,
          color: AppColor.black,
        ),
      ),
    );
  }
}
