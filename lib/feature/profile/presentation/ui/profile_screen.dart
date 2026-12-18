import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/feature/profile/presentation/cubit/profile_cubit.dart';
import 'package:bookia/core/routes/app_routes.dart';
import 'package:bookia/feature/profile/presentation/ui/widgets/profile_app_bar.dart';
import 'package:bookia/feature/profile/presentation/ui/widgets/profile_avatar.dart';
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
              // ignore update states
              buildWhen: (_, state) =>
                  state is ProfileInitial ||
                  state is GetProfileLoading ||
                  state is GetProfileSucsess ||
                  state is GetProfileError,
              builder: (context, state) {
                if (state is GetProfileLoading || state is ProfileInitial) {
                  return CircularProgressIndicator();
                } else if (state is GetProfileSucsess) {
                  return Row(
                    children: [
                      ProfileAvatar(
                        image: state.profileData?.image,
                        radius: 36.r,
                      ),
                      12.horizontalSpace,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              state.profileData?.name ?? "",
                              style: AppTextStyle.dmRegular18,
                            ),
                            Text(
                              state.profileData?.email ?? "",
                              style: AppTextStyle.dmRegular14.copyWith(
                                color: AppColor.gray80,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                } else {
                  return Text("Error");
                }
              },
            ),
            24.verticalSpace,
            ProfileOptionItem(
              title: "My Order",
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.orderHistoryScreen,
              ),
            ),

            // edit profile
            ProfileOptionItem(
              title: "Edit Profile",
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.editProfileScreen,
                  arguments: context.read<ProfileCubit>(),
                );
              },
            ),

            // reset password
            ProfileOptionItem(
              title: "Reset Password", 
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.updatePasswordScreen,
                );
              }
            ),
            ProfileOptionItem(
              title: "FAQ",
              onTap: () => Navigator.pushNamed(context, AppRoutes.faqScreen),
            ),

            // contact us, fill from profile
            ProfileOptionItem(
              title: "Contact Us",
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.contactUsScreen,
                arguments: context.read<ProfileCubit>().profile,
              ),
            ),
            ProfileOptionItem(
              title: "Privacy & Terms",
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.privacyTermsScreen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}