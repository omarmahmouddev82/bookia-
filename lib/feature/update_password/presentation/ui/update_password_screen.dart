import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/core/utils/app_dialogs.dart';
import 'package:bookia/core/widgets/app_button.dart';
import 'package:bookia/core/widgets/arrow_back.dart';
import 'package:bookia/core/widgets/custom_text_form_felid.dart';
import 'package:bookia/feature/update_password/presentation/cubit/update_password_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UpdatePasswordScreen extends StatefulWidget {
  const UpdatePasswordScreen({super.key});

  @override
  State<UpdatePasswordScreen> createState() => _UpdatePasswordScreenState();
}

class _UpdatePasswordScreenState extends State<UpdatePasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final currentController = TextEditingController();
  final newController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  void dispose() {
    currentController.dispose();
    newController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void updatePassword() {
    if (!(formKey.currentState?.validate() ?? false)) return;
    context.read<UpdatePasswordCubit>().updatePassword(
      currentPassword: currentController.text,
      newPassword: newController.text,
      confirmPassword: confirmController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<UpdatePasswordCubit, UpdatePasswordState>(
      listener: (context, state) {
        if (state is UpdatePasswordLoading) {
          showLoadingDialog(context);
        } else if (state is UpdatePasswordSuccess) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Password updated")),
          );
          Navigator.pop(context);
        } else if (state is UpdatePasswordError) {
          Navigator.pop(context);
          showErrorDialog(context, state.message);
        }
      },
      child: buildBody(),
    );
  }

  Widget buildBody() {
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
                      63.verticalSpace,
                      Center(
                        child: Text(
                          "New Password",
                          style: AppTextStyle.dmRegular30,
                        ),
                      ),
                      72.verticalSpace,
                      Form(
                        key: formKey,
                        child: Column(
                          children: [
                            CustomTextFormFelid(
                              controller: currentController,
                              hintText: "Current Password",
                              isPassword: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Current password is required";
                                }
                                return null;
                              },
                            ),
                            28.verticalSpace,
                            CustomTextFormFelid(
                              controller: newController,
                              hintText: "New Password",
                              isPassword: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "New password is required";
                                }
                                if (value.length < 8) {
                                  return "Password must be at least 8 chars";
                                }
                                return null;
                              },
                            ),
                            28.verticalSpace,
                            CustomTextFormFelid(
                              controller: confirmController,
                              hintText: "Confirm Password",
                              isPassword: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Confirm password is required";
                                }
                                if (value != newController.text) {
                                  return "Passwords do not match";
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      30.verticalSpace,
                      AppButton(
                        title: "Update Password",
                        onTap: updatePassword,
                      ),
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