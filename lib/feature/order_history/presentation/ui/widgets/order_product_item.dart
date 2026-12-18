import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/feature/cart/presentation/ui/widgets/quantityButton.dart';
import 'package:bookia/feature/order_history/data/models/order_details_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderProductItem extends StatelessWidget {
  final OrderProductModel product;

  const OrderProductItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: Image.network(
              product.image ?? "",
              width: 60.w,
              height: 70.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 60.w,
                  height: 70.h,
                  color: AppColor.backGround,
                  child: const Icon(Icons.book),
                );
              },
            ),
          ),
          12.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name ?? "",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.dmRegular18,
                ),
                6.verticalSpace,
                Text(
                  product.category ?? "",
                  style: AppTextStyle.dmRegular14.copyWith(
                    color: AppColor.grayColor,
                  ),
                ),
              ],
            ),
          ),
          // order placed, quantity fixed
          QuantityButton(icon: Icons.remove, onTap: () {}),
          8.horizontalSpace,
          Text('${product.quantity}', style: AppTextStyle.dmRegular18),
          8.horizontalSpace,
          QuantityButton(icon: Icons.add, onTap: () {}),
        ],
      ),
    );
  }
}
