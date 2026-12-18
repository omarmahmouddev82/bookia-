import 'package:bookia/core/utils/app_validator.dart';
import 'package:bookia/core/widgets/app_button.dart';
import 'package:bookia/core/widgets/custom_text_form_felid.dart';
import 'package:bookia/feature/auth/presentation/ui/widgets/footer.dart';
import 'package:bookia/feature/forget_password/presentation/cubit/forget_password_cubit.dart';
import 'package:bookia/feature/forget_password/presentation/ui/widgets/forget_password_header.dart';
import 'package:bookia/core/utils/app_dialogs.dart';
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
          showLoadingDialog(context);
        } else if (state is SendCodeSuccess) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Code sent, check your email")),
          );
        } else if (state is SendCodeError) {
          Navigator.pop(context);
          showErrorDialog(context, state.message);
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
                    const ForgetPasswordHeader(
                      title: "Forgot Password?",
                      subtitle: "Don't worry! It occurs. Please enter the email address linked with your account.",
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
