import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/feature/home/data/models/books_model.dart';
import 'package:bookia/feature/home/presentation/cubit/home_cubit.dart';
import 'package:bookia/feature/home/presentation/ui/widgets/book_item.dart';
import 'package:bookia/feature/home/presentation/ui/widgets/home_app_bar.dart';
import 'package:bookia/feature/home/presentation/ui/widgets/home_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback? onNavigateToCart;

  const HomeScreen({super.key, this.onNavigateToCart});

  SliverGridDelegate get _gridDelegate =>
      SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: .50,
        mainAxisSpacing: 14.h,
        crossAxisSpacing: 18.w,
      );

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeCubit, HomeState>(
      listener: (context, state) {
        if (state is AddToCartLoading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) =>
                const Center(child: CircularProgressIndicator()),
          );
        } else if (state is AddToCartSuccess) {
          Navigator.pop(context);
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(
                "Product Added Successfully",
                style: AppTextStyle.dmRegular18,
              ),
            ),
          );
        } else if (state is AddToCartError) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Failed to add product")),
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 0),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const HomeAppBar(),
                      24.verticalSpace,
                      const HomeBanner(),
                      24.verticalSpace,
                    ],
                  ),
                ),
              ),

              BlocBuilder<HomeCubit, HomeState>(
                buildWhen: (previous, current) =>
                    current is HomeInitial ||
                    current is GetBestSellerError ||
                    current is GetBestSellerLoading ||
                    current is GetBestSellerSuccess,
                builder: (context, state) {
                  if (state is GetBestSellerSuccess) {
                    final products = state.products ?? [];
                    return SliverPadding(
                      padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 24.h),
                      sliver: SliverGrid(
                        gridDelegate: _gridDelegate,
                        delegate: SliverChildBuilderDelegate(
                          (context, index) =>
                              BookItem(product: products[index]),
                          childCount: products.length,
                        ),
                      ),
                    );
                  }
                  if (state is GetBestSellerError) {
                    return const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(child: Text("Error")),
                    );
                  }
                  return SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    sliver: Skeletonizer.sliver(
                      enabled: true,
                      child: SliverGrid(
                        gridDelegate: _gridDelegate,
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => BookItem(
                            product: Products(
                              name: "name test",
                              price: "240",
                              image:"https://images.pexels.com/photos/674010/pexels-photo-674010.jpeg",
                            ),
                          ),
                          childCount: 8,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}