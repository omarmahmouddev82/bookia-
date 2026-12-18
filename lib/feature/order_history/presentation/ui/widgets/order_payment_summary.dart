import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderPaymentSummary extends StatelessWidget {
  final String? subTotal;

  const OrderPaymentSummary({super.key, required this.subTotal});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Payment Summary",
          style: AppTextStyle.dmRegular18.copyWith(color: AppColor.black),
        ),
        16.verticalSpace,
        Row(
          children: [
            Text("Price", style: AppTextStyle.dmRegular16),
            const Spacer(),
            Text(
              "\$ $subTotal",
              style: AppTextStyle.dmRegular16.copyWith(color: AppColor.black),
            ),
          ],
        ),
        12.verticalSpace,
        // Server issue: no delivery fee, static
        Row(
          children: [
            Text("Delivery Fee", style: AppTextStyle.dmRegular16),
            const Spacer(),
            Text(
              "\$2.0",
              style: AppTextStyle.dmRegular14.copyWith(
                color: AppColor.grayColor,
                decoration: TextDecoration.lineThrough,
              ),
            ),
            8.horizontalSpace,
            Text(
              "\$1.0",
              style: AppTextStyle.dmRegular16.copyWith(color: AppColor.black),
            ),
          ],
        ),
      ],
    );
  }
}
