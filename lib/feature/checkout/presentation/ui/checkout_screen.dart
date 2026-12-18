import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/core/utils/app_validator.dart';
import 'package:bookia/feature/checkout/data/repo/checkout_repo.dart';
import 'package:bookia/feature/checkout/presentation/ui/submit_screen.dart';
import 'package:bookia/feature/checkout/presentation/ui/widgets/button.dart';
import 'package:bookia/feature/checkout/presentation/ui/widgets/drop_down.dart';
import 'package:bookia/feature/checkout/presentation/ui/widgets/header.dart';
import 'package:bookia/feature/checkout/presentation/ui/widgets/text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckoutScreen extends StatefulWidget {
  final double total;

  const CheckoutScreen({super.key, required this.total});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  int? selectedGovernorate;
  bool isLoading = false;

  @override
  void dispose() {
    nameController.dispose();
    addressController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  Future<void> submitOrder() async {
    if (isLoading) return;
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (selectedGovernorate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select your governorate')),
      );
      return;
    }

    setState(() => isLoading = true);
    final error = await CheckoutRepo.placeOrder(
      name: nameController.text.trim(),
      phone: phoneController.text.trim(),
      address: addressController.text.trim(),
      governorateId: selectedGovernorate!,
    );
    if (!mounted) return;
    setState(() => isLoading = false);
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SubmitScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Scaffold(
          backgroundColor: AppColor.backGround,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  16.verticalSpace,
                  const CheckoutHeader(),
                  30.verticalSpace,
                  Expanded(
                    child: SingleChildScrollView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      child: Column(
                        children: [
                          Form(
                            key: formKey,
                            child: Column(
                              children: [
                                CheckoutTextField(
                                  hintText: 'Full Name',
                                  controller: nameController,
                                  validator: AppValidator.fullName,
                                ),
                                16.verticalSpace,
                                CheckoutTextField(
                                  hintText: 'Address',
                                  controller: addressController,
                                  validator: AppValidator.address,
                                ),
                                16.verticalSpace,
                                CheckoutTextField(
                                  hintText: 'Phone Number',
                                  controller: phoneController,
                                  keyboardType: TextInputType.phone,
                                  validator: AppValidator.phone,
                                ),
                              ],
                            ),
                          ),
                          16.verticalSpace,
                          GovernorateDropdown(
                            selectedGovernorate: selectedGovernorate,
                            onChanged: (value) {
                              setState(() {
                                selectedGovernorate = value;
                              });
                            },
                          ),
                          16.verticalSpace,
                        ],
                      ),
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total:',
                        style: AppTextStyle.dmRegular20.copyWith(
                          color: AppColor.gray80,
                        ),
                      ),
                      Text(
                        'EGP ${widget.total.toStringAsFixed(2)}',
                        style: AppTextStyle.dmRegular20.copyWith(
                          color: AppColor.black,
                        ),
                      ),
                    ],
                  ),
                  20.verticalSpace,
                  SubmitOrderButton(
                    onPressed: submitOrder,
                    isLoading: isLoading,
                    text: 'Submit Order',
                  ),
                  20.verticalSpace,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}