import 'package:bookia/core/routes/app_routes.dart';
import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/core/utils/app_dialogs.dart';
import 'package:bookia/core/widgets/app_button.dart';
import 'package:bookia/core/widgets/arrow_back.dart';
import 'package:bookia/feature/auth/presentation/ui/widgets/footer.dart';
import 'package:bookia/feature/forget_password/presentation/cubit/forget_password_cubit.dart';
import 'package:bookia/feature/forget_password/presentation/ui/widgets/otp_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final codeController = TextEditingController();
  final int codeLength = 6;

  // email from previous screen
  String get email =>
      ModalRoute.of(context)?.settings.arguments as String? ?? "";

  @override
  void dispose() {
    codeController.dispose();
    super.dispose();
  }

  void verify() {
    if (codeController.text.length < codeLength) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter the full code")),
      );
      return;
    }
    // Temporary: no real code arrives (server 500), so skip check
    goToNewPassword();
    // context.read<ForgetPasswordCubit>().checkCode(email, codeController.text);
  }

  // open new password screen
  void goToNewPassword() {
    Navigator.pushNamed(
      context,
      AppRoutes.createNewPasswordScreen,
      arguments: codeController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgetPasswordCubit, ForgetPasswordState>(
      listener: (context, state) {
        if (state is CheckCodeLoading) {
          showLoadingDialog(context);
        } else if (state is CheckCodeSuccess) {
          Navigator.pop(context);
          goToNewPassword();
        } else if (state is CheckCodeError) {
          Navigator.pop(context);
          showErrorDialog(context, state.message);
        }
      },
      child: buildBody(context),
    );
  }

  Widget buildBody(BuildContext context) {
    return Scaffold(
      // tap hides keyboard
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
                      Text("OTP Verification", style: AppTextStyle.dmRegular30),
                      10.verticalSpace,
                      Text(
                        "Enter the verification code we just sent on your email address.",
                        style: AppTextStyle.dmRegular16.copyWith(
                          color: AppColor.grayColor,
                          height: 1.5,
                        ),
                      ),
                      30.verticalSpace,
                      OtpField(controller: codeController, length: codeLength),
                      38.verticalSpace,
                      AppButton(title: "Verify", onTap: verify),
                      const Spacer(),
                      24.verticalSpace,
                      AuthFooter(
                        message: "Remember Password?",
                        actionText: "Login",
                        // back to login
                        onTap: () => Navigator.popUntil(
                          context,
                          (route) =>
                              route.settings.name == AppRoutes.loginScreen,
                        ),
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
