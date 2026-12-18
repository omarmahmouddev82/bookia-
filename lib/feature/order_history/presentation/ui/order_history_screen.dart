import 'package:bookia/core/routes/app_routes.dart';
import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/core/widgets/arrow_back.dart';
import 'package:bookia/feature/order_history/presentation/cubit/order_history_cubit.dart';
import 'package:bookia/feature/order_history/presentation/ui/widgets/order_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backGround,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: Column(
            children: [
              28.verticalSpace,
              // title in center => stack
              Stack(
                alignment: Alignment.center,
                children: [
                  Text(
                    "My Orders",
                    style: AppTextStyle.dmRegular24.copyWith(
                      color: AppColor.black,
                    ),
                  ),
                  const Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: ArrowBack(),
                  ),
                ],
              ),
              24.verticalSpace,
              Expanded(
                child: BlocBuilder<OrderHistoryCubit, OrderHistoryState>(
                  builder: (context, state) {
                    if (state is OrdersError) {
                      return Center(child: Text(state.message));
                    }
                    if (state is OrdersSuccess) {
                      if (state.orders.isEmpty) {
                        return const Center(child: Text("No orders yet"));
                      }
                      return ListView.separated(
                        itemCount: state.orders.length,
                        separatorBuilder: (context, index) => 16.verticalSpace,
                        itemBuilder: (context, index) {
                          return OrderItem(
                            order: state.orders[index],
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.orderDetailsScreen,
                                arguments: state.orders[index].id,
                              );
                            },
                          );
                        },
                      );
                    }
                    return const Center(child: CircularProgressIndicator());
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
