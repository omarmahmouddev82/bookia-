import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/feature/profile/presentation/cubit/profile_cubit.dart';
import 'package:bookia/feature/profile/presentation/ui/widgets/profile_app_bar.dart';
import 'package:bookia/feature/profile/presentation/ui/widgets/profile_option_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            16.verticalSpace,
            ProfileAppBar(),
            12.verticalSpace,
            BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, state) {
                if (state is GetProfileLoading || state is ProfileInitial) {
                  return CircularProgressIndicator();
                } 
                else if (state is GetProfileSucsess) {
                  return Row(
                    children: [
                      Builder(
                        builder: (context) {
                          final image = state.profileData?.image ?? "";
                          return CircleAvatar(
                            radius: 36.r,
                            backgroundColor: AppColor.outlineGray,
                            backgroundImage: image.isNotEmpty? NetworkImage(image) : null,
                            child: image.isEmpty?
                                Icon(Icons.person, size: 36.r, color: AppColor.white) : null,
                          );
                        },
                      ),
                      12.horizontalSpace,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              state.profileData?.name??"",
                              style: AppTextStyle.dmRegular18,
                            ), 
                            Text(
                              state.profileData?.email??"",
                              style: AppTextStyle.dmRegular14.copyWith(
                                color: AppColor.gray80,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }
                else {
                  return Text("Error");
                }
              },
            ),
            24.verticalSpace,
            ProfileOptionItem(title: "My Order", onTap: (){}),
            ProfileOptionItem(title: "Edit Profile", onTap: (){}),
            ProfileOptionItem(title: "Reset Password", onTap: (){}),
            ProfileOptionItem(title: "FAQ", onTap: (){}),
            ProfileOptionItem(title: "Contact Us", onTap: (){}),
            ProfileOptionItem(title: "Privacy & Terms", onTap: (){}),
          ],
        ),
      ),
    );
  }
}