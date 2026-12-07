import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ProfileOptionItem extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  const ProfileOptionItem({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(6.r),
          child: Container(
            width: double.infinity,
            height: 56.w,
            padding: EdgeInsets.symmetric(horizontal: 16.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6.r),
              border: Border.all(color: AppColor.outlineGray),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyle.dmRegular18.copyWith(
                      color: AppColor.gray60,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {}, 
                  icon: SvgPicture.asset("assets/icons/arrow.svg")
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}