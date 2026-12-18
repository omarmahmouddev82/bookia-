import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/core/utils/app_validator.dart';
import 'package:bookia/core/widgets/app_button.dart';
import 'package:bookia/core/widgets/custom_text_form_felid.dart';
import 'package:bookia/feature/auth/presentation/ui/widgets/footer.dart';
import 'package:bookia/feature/forget_password/presentation/cubit/forget_password_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  void sendCode() {
    if (!(formKey.currentState?.validate() ?? false)) return;
    context.read<ForgetPasswordCubit>().sendCode(emailController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgetPasswordCubit, ForgetPasswordState>(
      listener: (context, state) {
        if (state is SendCodeLoading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => const AlertDialog(
              backgroundColor: Colors.transparent,
              content: Center(child: CircularProgressIndicator()),
            ),
          );
        } 
        else if (state is SendCodeSuccess) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Code sent, check your email")),
          );
        } 
        else if (state is SendCodeError) {
          Navigator.pop(context);
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              content: Text(state.message, textAlign: TextAlign.center),
            ),
          );
        }
      },
      child: buildBody(context),
    );
  }

  Widget buildBody(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(12.r),
                      child: Container(
                        width: 41.w,
                        height: 41.h,
                        decoration: BoxDecoration(
                          color: AppColor.white,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(color: AppColor.outlineGray),
                        ),
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          size: 18.r,
                          color: AppColor.black,
                        ),
                      ),
                    ),
                    24.verticalSpace,
                    Text("Forgot Password?", style: AppTextStyle.dmRegular30),
                    10.verticalSpace,
                    Text(
                      "Don't worry! It occurs. Please enter the email address linked with your account.",
                      style: AppTextStyle.dmRegular16.copyWith(
                        color: AppColor.grayColor,
                        height: 1.5,
                      ),
                    ),
                    30.verticalSpace,
                    Form(
                      key: formKey,
                      child: CustomTextFormFelid(
                        controller: emailController,
                        hintText: "Enter your email",
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Email is required";
                          }
                          if (!AppValidator.isEmailValid(value.trim())) {
                            return "Please enter a valid email";
                          }
                          return null;
                        },
                      ),
                    ),
                    38.verticalSpace,
                    AppButton(title: "Send Code", onTap: sendCode),
                    const Spacer(),
                    24.verticalSpace,
                    AuthFooter(
                      message: "Remember Password?",
                      actionText: "Login",
                      onTap: () => Navigator.pop(context),
                    ),
                    24.verticalSpace,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}