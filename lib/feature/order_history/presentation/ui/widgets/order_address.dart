import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/feature/order_history/data/models/order_details_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderAddress extends StatelessWidget {
  final OrderDetailsModel order;

  const OrderAddress({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Delivery Address",
          style: AppTextStyle.dmRegular18.copyWith(color: AppColor.black),
        ),
        12.verticalSpace,
        Text(
          order.name ?? "",
          style: AppTextStyle.dmRegular16.copyWith(color: AppColor.black),
        ),
        4.verticalSpace,
        Text(
          "${order.address}, ${order.governorate}",
          style: AppTextStyle.dmRegular14.copyWith(color: AppColor.grayColor),
        ),
        12.verticalSpace,

        // Server issue: no edit address / note api
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: [
            OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.edit_note, size: 16.r, color: AppColor.black),
              label: Text(
                "Edit Address",
                style: AppTextStyle.dmRegular14.copyWith(color: AppColor.black),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.note_add_outlined, size: 16.r, color: AppColor.black),
              label: Text(
                "Add Note",
                style: AppTextStyle.dmRegular14.copyWith(color: AppColor.black),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
