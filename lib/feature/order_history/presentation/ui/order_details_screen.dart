import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/core/widgets/app_button.dart';
import 'package:bookia/core/widgets/arrow_back.dart';
import 'package:bookia/feature/order_history/presentation/cubit/order_history_cubit.dart';
import 'package:bookia/feature/order_history/presentation/ui/widgets/order_address.dart';
import 'package:bookia/feature/order_history/presentation/ui/widgets/order_payment_summary.dart';
import 'package:bookia/feature/order_history/presentation/ui/widgets/order_product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      body: SafeArea(
        child: BlocBuilder<OrderHistoryCubit, OrderHistoryState>(
          builder: (context, state) {
            if (state is OrderDetailsError) {
              return Center(child: Text(state.message));
            }
            if (state is! OrderDetailsSuccess) {
              return const Center(child: CircularProgressIndicator());
            }
            final order = state.order;
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 22.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  28.verticalSpace,
                  // title in center => stack
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Text(
                        "#${order.orderCode}",
                        style: AppTextStyle.dmRegular20.copyWith(
                          color: AppColor.black,
                        ),
                      ),
                      const Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: ArrowBack(),
                      ),
                    ],
                  ),
                  Expanded(
                    child: ListView(
                      children: [
                        32.verticalSpace,
                        OrderAddress(order: order),
                        Divider(height: 32.h, color: AppColor.outlineGray),

                        for (var product in order.products)
                          OrderProductItem(product: product),
                        Divider(height: 32.h, color: AppColor.outlineGray),

                        // discount
                        Container(
                          padding: EdgeInsets.all(16.r),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: AppColor.outlineGray),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.discount_outlined, color: AppColor.mainColor),
                              12.horizontalSpace,
                              Expanded(
                                child: Text(
                                  "1 Discount is Applies",
                                  style: AppTextStyle.dmRegular16.copyWith(
                                    color: AppColor.black,
                                  ),
                                ),
                              ),
                              const Icon(Icons.arrow_forward_ios, size: 16),
                            ],
                          ),
                        ),
                        32.verticalSpace,
                        OrderPaymentSummary(subTotal: order.subTotal),
                        24.verticalSpace,
                      ],
                    ),
                  ),

                  // payment method
                  Row(
                    children: [
                      Icon(
                        Icons.account_balance_wallet_outlined,
                        color: AppColor.mainColor,
                      ),
                      12.horizontalSpace,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Cash/Wallet",
                              style: AppTextStyle.dmRegular16.copyWith(
                                color: AppColor.black,
                              ),
                            ),
                            Text(
                              "\$ ${order.total}",
                              style: AppTextStyle.dmRegular14.copyWith(
                                color: AppColor.mainColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.keyboard_arrow_down),
                    ],
                  ),
                  16.verticalSpace,
                  // Server issue: no reorder api
                  AppButton(title: "Order", onTap: () {}),
                  20.verticalSpace,
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}