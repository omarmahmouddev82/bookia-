import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/core/utils/app_dialogs.dart';
import 'package:bookia/core/utils/app_validator.dart';
import 'package:bookia/core/widgets/app_button.dart';
import 'package:bookia/core/widgets/arrow_back.dart';
import 'package:bookia/core/widgets/custom_text_form_felid.dart';
import 'package:bookia/feature/contact_us/presentation/cubit/contact_us_cubit.dart';
import 'package:bookia/feature/profile/data/models/profile_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContactUsScreen extends StatefulWidget {
  final ProfileData? profile;

  const ContactUsScreen({super.key, this.profile});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final formKey = GlobalKey<FormState>();
  // name, email from profile
  late final nameController = TextEditingController(text: widget.profile?.name);
  late final emailController = TextEditingController(text: widget.profile?.email);
  final subjectController = TextEditingController();
  final messageController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    subjectController.dispose();
    messageController.dispose();
    super.dispose();
  }

  void sendMessage() {
    if (!(formKey.currentState?.validate() ?? false)) return;
    context.read<ContactUsCubit>().sendMessage(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      subject: subjectController.text.trim(),
      message: messageController.text.trim(),
    );
  }

  String? requiredField(String? value, String field) {
    if (value == null || value.trim().isEmpty) return "$field is required";
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ContactUsCubit, ContactUsState>(
      listener: (context, state) {
        if (state is ContactUsLoading) {
          showLoadingDialog(context);
        } 
        else if (state is ContactUsSuccess) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Message sent successfully")),
          );
          Navigator.pop(context);
        } 
        else if (state is ContactUsError) {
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
                      40.verticalSpace,
                      Center(
                        child: Text(
                          "Contact Us",
                          style: AppTextStyle.dmRegular30,
                        ),
                      ),
                      12.verticalSpace,
                      Center(
                        child: Text(
                          "Send us your message and we will reply to your email",
                          textAlign: TextAlign.center,
                          style: AppTextStyle.dmRegular16.copyWith(
                            color: AppColor.grayColor,
                          ),
                        ),
                      ),
                      40.verticalSpace,
                      Form(
                        key: formKey,
                        child: Column(
                          children: [
                            CustomTextFormFelid(
                              controller: nameController,
                              hintText: "Name",
                              validator: (value) => requiredField(value, "Name"),
                            ),
                            20.verticalSpace,
                            CustomTextFormFelid(
                              controller: emailController,
                              hintText: "Email",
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
                            20.verticalSpace,
                            CustomTextFormFelid(
                              controller: subjectController,
                              hintText: "Subject",
                              validator: (value) => requiredField(value, "Subject"),
                            ),
                            20.verticalSpace,
                            CustomTextFormFelid(
                              controller: messageController,
                              hintText: "Message",
                              maxLines: 5,
                              validator: (value) => requiredField(value, "Message"),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      30.verticalSpace,
                      AppButton(title: "Send Message", onTap: sendMessage),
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