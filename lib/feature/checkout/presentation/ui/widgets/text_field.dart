import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckoutTextField extends StatefulWidget {
  final String hintText;
  final TextInputType keyboardType;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputAction textInputAction;

  const CheckoutTextField({
    super.key,
    required this.hintText,
    this.keyboardType = TextInputType.text,
    this.controller,
    this.validator,
    this.textInputAction = TextInputAction.next,
  });

  @override
  State<CheckoutTextField> createState() => _CheckoutTextFieldState();
}

class _CheckoutTextFieldState extends State<CheckoutTextField> {
  final FocusNode _focusNode = FocusNode();
  final GlobalKey<FormFieldState<String>> _fieldKey =
      GlobalKey<FormFieldState<String>>();
  bool _hasError = false;
  bool _isValidAfterError = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    if (!mounted) return;

    if (!_focusNode.hasFocus) {
      final currentValue =
          widget.controller?.text ?? _fieldKey.currentState?.value;
      final validationMessage = widget.validator?.call(currentValue);

      setState(() {
        if (validationMessage == null &&
            currentValue != null &&
            currentValue.trim().isNotEmpty) {
          _hasError = false;
          _isValidAfterError = true;
        } else if (validationMessage != null) {
          _hasError = true;
          _isValidAfterError = false;
        }
      });

      _fieldKey.currentState?.validate();
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final OutlineInputBorder validBrandBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(color: AppColor.mainColor, width: 1.5),
    );

    return TextFormField(
      key: _fieldKey,
      focusNode: _focusNode,
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      cursorColor: AppColor.mainColor,
      validator: (value) {
        final error = widget.validator?.call(value);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          if (error != null && !_hasError) {
            setState(() {
              _hasError = true;
              _isValidAfterError = false;
            });
          } 
          else if (error == null && _hasError) {
            setState(() {
              _hasError = false;
              _isValidAfterError = true;
            });
          }
        });
        return error;
      },
      onChanged: (value) {
        if (_hasError || _isValidAfterError) {
          final isNowValid =
              widget.validator?.call(value) == null && value.trim().isNotEmpty;
          setState(() {
            if (isNowValid) {
              _hasError = false;
              _isValidAfterError = true;
              _fieldKey.currentState?.validate();
            } 
            else {
              _isValidAfterError = false;
            }
          });
        }
      },
      style: AppTextStyle.dmRegular16,
      scrollPadding: EdgeInsets.only(bottom: 120.h),
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: AppTextStyle.dmRegular16,
        filled: true,
        fillColor: AppColor.white,
        contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: AppColor.outlineGray),
        ),
        enabledBorder: _isValidAfterError? validBrandBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: BorderSide(color: AppColor.outlineGray),
              ),
        focusedBorder: _isValidAfterError? validBrandBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: BorderSide(color: AppColor.mainColor),
              ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}