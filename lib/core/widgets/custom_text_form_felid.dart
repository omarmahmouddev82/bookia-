import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:flutter/material.dart';

class CustomTextFormFelid extends StatefulWidget {
  final String hintText;
  final bool isPassword; 
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final bool? autofocus;
  final void Function (String?)? onChanged;
  final int maxLines;
  const CustomTextFormFelid({super.key, required this.hintText, this.isPassword = false, this.validator, this.controller, this.autofocus, this.onChanged, this.maxLines = 1});

  @override
  State<CustomTextFormFelid> createState() => _CustomTextFormFelidState();
}

class _CustomTextFormFelidState extends State<CustomTextFormFelid> {
  bool isObsecure = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: widget.onChanged,
      autofocus: widget.autofocus??false,
      controller: widget.controller,
      validator: widget.validator,
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.left,
      obscureText: widget.isPassword && isObsecure,
      maxLines: widget.maxLines,
      decoration: InputDecoration(
        fillColor: Colors.white,
        filled: true,
        hintStyle: AppTextStyle.hintTextStyle,
        hintText: widget.hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: AppColor.borderColor,
          )
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: AppColor.borderColor,
          )
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: AppColor.mainColor,
          )
        ),
        suffixIcon: widget.isPassword? InkWell(
          onTap: () {
            setState(() {
              isObsecure =! isObsecure;
            });
          },
          // icon follows state
          child: Icon(isObsecure ? Icons.visibility : Icons.visibility_off)
        ): null,
      ),
      cursorColor: AppColor.mainColor,
      onTapOutside: (event) {
        FocusScope.of(context).unfocus();
      },
    );
  }
}