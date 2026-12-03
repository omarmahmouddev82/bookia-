import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/feature/home/presentation/cubit/home_cubit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeBanner extends StatefulWidget {
  const HomeBanner({super.key});

  @override
  State<HomeBanner> createState() => _HomeBannerState();
}

class _HomeBannerState extends State<HomeBanner> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          current is GetSlidersLoading ||
          current is GetSlidersSuccess ||
          current is GetSlidersError,
      builder: (context, state) {
        final cubit = context.read<HomeCubit>();
        final sliders = cubit.sliderModels?.data?.sliders ?? [];

        return Column(
          children: [
            Container(
              height: 150.h,
              width: double.infinity,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: AppColor.mainColor,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: sliders.isEmpty? Center(
                child: (state is GetSlidersError ||state is GetSlidersSuccess)? 
                const Icon(
                  Icons.image_not_supported_outlined,
                  color: Colors.white,
                  size: 50,
                )
                : const CircularProgressIndicator(color: Colors.white),
              )
              : PageView.builder(
                controller: _controller,
                itemCount: sliders.length,
                onPageChanged: (index) =>
                    setState(() => _currentIndex = index),
                itemBuilder: (context, index) {
                  final imageUrl = sliders[index].image ?? '';
                  if (imageUrl.isEmpty) {
                    return const Center(
                      child: Icon(Icons.broken_image_outlined),
                    );
                  }
                  return Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) {
                      debugPrint('Image Error: $error');
                      return const Center(
                        child: Icon(
                          Icons.broken_image_outlined,
                          color: Colors.white,
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            if (sliders.length > 1) ...[
              12.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(sliders.length, (index) {
                  final isActive = index == _currentIndex;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    height: 8.h,
                    width: isActive ? 22.w : 8.w,
                    decoration: BoxDecoration(
                      color: isActive? AppColor.mainColor: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  );
                }),
              ),
            ],
          ],
        );
      },
    );
  }
}