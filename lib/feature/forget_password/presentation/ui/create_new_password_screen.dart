import 'package:bookia/core/routes/app_routes.dart';
import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/core/widgets/app_button.dart';
import 'package:bookia/core/widgets/arrow_back.dart';
import 'package:bookia/core/widgets/custom_text_form_felid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateNewPasswordScreen extends StatefulWidget {
  const CreateNewPasswordScreen({super.key});

  @override
  State<CreateNewPasswordScreen> createState() =>
      _CreateNewPasswordScreenState();
}

class _CreateNewPasswordScreenState extends State<CreateNewPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void resetPassword() {
    if (!(formKey.currentState?.validate() ?? false)) return;
    // Temporary: reset not linked, no real code (server 500)
    goToPasswordChanged();
  }

  // open success screen
  void goToPasswordChanged() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.passwordChangedScreen,
      (route) => route.settings.name == AppRoutes.loginScreen,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        behavior: HitTestBehavior.opaque,
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 22.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      28.verticalSpace,
                      const ArrowBack(),
                      24.verticalSpace,
                      Text(
                        "Create new password",
                        style: AppTextStyle.dmRegular30,
                      ),
                      10.verticalSpace,
                      Text(
                        "Your new password must be unique from those previously used.",
                        style: AppTextStyle.dmRegular16.copyWith(
                          color: AppColor.grayColor,
                          height: 1.5,
                        ),
                      ),
                      30.verticalSpace,
                      Form(
                        key: formKey,
                        child: Column(
                          children: [
                            CustomTextFormFelid(
                              controller: passwordController,
                              hintText: "New Password",
                              isPassword: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Password is required";
                                }
                                if (value.length < 8) {
                                  return "Password must be at least 8 chars";
                                }
                                return null;
                              },
                            ),
                            15.verticalSpace,
                            CustomTextFormFelid(
                              controller: confirmPasswordController,
                              hintText: "Confirm Password",
                              isPassword: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Confirm password is required";
                                }
                                if (value != passwordController.text) {
                                  return "Passwords do not match";
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      38.verticalSpace,
                      AppButton(title: "Reset Password", onTap: resetPassword),
                      24.verticalSpace,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}