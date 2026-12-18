import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GovernorateDropdown extends StatelessWidget {
  final int? selectedGovernorate;
  final ValueChanged<int?> onChanged;

  const GovernorateDropdown({
    super.key,
    required this.selectedGovernorate,
    required this.onChanged,
  });

  // server ids
  static const Map<int, String> governorates = {
    1: 'Cairo',
    2: 'Giza',
    3: 'Alexandria',
    4: 'Dakahlia',
    5: 'Red Sea',
    6: 'Beheira',
    7: 'Fayoum',
    8: 'Gharbiya',
    9: 'Ismailia',
    10: 'Menofia',
    11: 'Minya',
    12: 'Qaliubiya',
    13: 'New Valley',
    14: 'Suez',
    15: 'Aswan',
    16: 'Assiut',
    17: 'Beni Suef',
    18: 'Port Said',
    19: 'Damietta',
    20: 'Sharkia',
    21: 'South Sinai',
    22: 'Kafr Al sheikh',
    23: 'Matrouh',
    24: 'Luxor',
    25: 'Qena',
    26: 'North Sinai',
    27: 'Sohag',
  };

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<int>(
      initialValue: selectedGovernorate,
      dropdownColor: AppColor.white,
      isExpanded: true,
      icon: Icon(
        Icons.keyboard_arrow_down,
        color: AppColor.grayColor,
        size: 25.r,
      ),
      hint: Text(
        'Governorate',
        style: AppTextStyle.dmRegular16,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColor.white,
        contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: AppColor.outlineGray),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: AppColor.outlineGray),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: AppColor.mainColor),
        ),
      ),
      items: governorates.entries.map((governorate) {
        return DropdownMenuItem<int>(
          value: governorate.key,
          child: Text(
            governorate.value,
            style: AppTextStyle.dmRegular16,
          ),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}