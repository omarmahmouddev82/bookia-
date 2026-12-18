import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/feature/order_history/data/models/order_history_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderItem extends StatelessWidget {
  final OrderModel order;
  final VoidCallback onTap;

  const OrderItem({super.key, required this.order, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        height: 100.h,
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColor.outlineGray),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    "Order No${order.orderCode}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.dmRegular16.copyWith(
                      color: AppColor.black,
                    ),
                  ),
                ),
                8.horizontalSpace,
                Text(
                  order.orderDate ?? "",
                  style: AppTextStyle.dmRegular14.copyWith(
                    color: AppColor.grayColor,
                  ),
                ),
              ],
            ),
            Divider(height: 20.h, color: AppColor.outlineGray),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Total Amount: ",
                  style: AppTextStyle.dmRegular16.copyWith(
                    color: AppColor.gray60,
                  ),
                ),
                Text(
                  "\$${order.total}",
                  style: AppTextStyle.dmRegular18.copyWith(
                    color: AppColor.black,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
