import 'dart:io';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/core/utils/app_dialogs.dart';
import 'package:bookia/core/widgets/app_button.dart';
import 'package:bookia/core/widgets/arrow_back.dart';
import 'package:bookia/feature/profile/presentation/cubit/profile_cubit.dart';
import 'package:bookia/feature/profile/presentation/ui/widgets/edit_profile_form.dart';
import 'package:bookia/feature/profile/presentation/ui/widgets/profile_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final cityController = TextEditingController();
  final addressController = TextEditingController();
  File? pickedImage;
  String networkImage = "";

  @override
  void initState() {
    super.initState();
    // fill current data
    final profile = context.read<ProfileCubit>().profile;
    nameController.text = profile?.name ?? "";
    phoneController.text = profile?.phone?.toString() ?? "";
    cityController.text = profile?.city?.toString() ?? "";
    addressController.text = profile?.address?.toString() ?? "";
    networkImage = profile?.image ?? "";
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    cityController.dispose();
    addressController.dispose();
    super.dispose();
  }

  // pick from gallery
  Future<void> pickImage() async {
    try {
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );
      if (picked == null) return;
      setState(() => pickedImage = File(picked.path));
    } catch (e) {
      if (!mounted) return;
      showErrorDialog(context, "Couldn't open gallery");
    }
  }

  void updateProfile() {
    if (!(formKey.currentState?.validate() ?? false)) return;
    context.read<ProfileCubit>().updateProfile(
      name: nameController.text.trim(),
      phone: phoneController.text.trim(),
      city: cityController.text.trim(),
      address: addressController.text.trim(),
      image: pickedImage,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is UpdateProfileLoading) {
          showLoadingDialog(context);
        } else if (state is UpdateProfileSuccess) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Profile updated"),
            )
          );
          Navigator.pop(context);
        } else if (state is UpdateProfileError) {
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
                    children: [
                      16.verticalSpace,
                      // title in center => stack
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Text("Edit Profile", style: AppTextStyle.dmRegular24),
                          const Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: ArrowBack(),
                          ),
                        ],
                      ),
                      30.verticalSpace,
                      ProfileAvatar(
                        image: networkImage,
                        file: pickedImage,
                        onTap: pickImage,
                      ),
                      40.verticalSpace,
                      EditProfileForm(
                        formKey: formKey,
                        nameController: nameController,
                        phoneController: phoneController,
                        cityController: cityController,
                        addressController: addressController,
                      ),
                      const Spacer(),
                      30.verticalSpace,
                      AppButton(title: "Update Profile", onTap: updateProfile),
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