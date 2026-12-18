import 'package:bookia/core/utils/app_validator.dart';
import 'package:bookia/core/widgets/custom_text_form_felid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfileForm extends StatelessWidget {
  const EditProfileForm({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.phoneController,
    required this.cityController,
    required this.addressController,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController cityController;
  final TextEditingController addressController;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          CustomTextFormFelid(
            controller: nameController,
            hintText: "Full Name",
            validator: AppValidator.fullName,
          ),
          16.verticalSpace,
          CustomTextFormFelid(
            controller: phoneController,
            hintText: "Phone",
            validator: AppValidator.phone,
          ),
          16.verticalSpace,
          CustomTextFormFelid(controller: cityController, hintText: "City"),
          16.verticalSpace,
          CustomTextFormFelid(
            controller: addressController,
            hintText: "Address",
          ),
        ],
      ),
    );
  }
}
