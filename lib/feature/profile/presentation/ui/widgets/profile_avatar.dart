import 'dart:io';

import 'package:bookia/core/theme/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    this.image,
    this.file,
    this.radius,
    this.onTap,
  });

  final String? image;
  final File? file;
  final double? radius;
  // shows camera icon
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final size = radius ?? 50.r;
    ImageProvider? provider;
    if (file != null) {
      provider = FileImage(file!);
    } else if (image != null && image!.isNotEmpty) {
      provider = NetworkImage(image!);
    }
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          CircleAvatar(
            radius: size,
            backgroundColor: AppColor.outlineGray,
            backgroundImage: provider,
            child: provider == null? Icon(
              Icons.person, size: size, color: AppColor.white
            ): null,
          ),
          if (onTap != null)
            Positioned(
              bottom: 2.r,
              right: 2.r,
              child: CircleAvatar(
                radius: 14.r,
                backgroundColor: AppColor.white,
                child: Icon(
                  Icons.camera_alt_outlined,
                  size: 16.r,
                  color: AppColor.mainColor,
                ),
              ),
            ),
        ],
      ),
    );
  }
}