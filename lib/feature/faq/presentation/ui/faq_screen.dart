import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/core/widgets/arrow_back.dart';
import 'package:bookia/feature/faq/presentation/cubit/faq_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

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
                    "FAQ",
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
                child: BlocBuilder<FaqCubit, FaqState>(
                  builder: (context, state) {
                    if (state is FaqError) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(state.message, textAlign: TextAlign.center),
                            12.verticalSpace,
                            TextButton(
                              onPressed: () => context.read<FaqCubit>().getFaqs(),
                              child: Text(
                                "Retry",
                                style: AppTextStyle.dmRegular16.copyWith(
                                  color: AppColor.mainColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                    if (state is! FaqSuccess) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return ListView.separated(
                      itemCount: state.faqs.length,
                      separatorBuilder: (context, index) => 12.verticalSpace,
                      itemBuilder: (context, index) {
                        final faq = state.faqs[index];
                        return Container(
                          decoration: BoxDecoration(
                            color: AppColor.white,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: AppColor.outlineGray),
                          ),
                          // question opens answer
                          child: ExpansionTile(
                            shape: const Border(),
                            collapsedShape: const Border(),
                            iconColor: AppColor.mainColor,
                            collapsedIconColor: AppColor.grayColor,
                            title: Text(
                              faq.question ?? "",
                              style: AppTextStyle.dmRegular16.copyWith(
                                color: AppColor.black,
                              ),
                            ),
                            childrenPadding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                            expandedAlignment: Alignment.centerLeft,
                            children: [
                              Text(
                                faq.answer ?? "",
                                style: AppTextStyle.dmRegular14.copyWith(
                                  color: AppColor.grayColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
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