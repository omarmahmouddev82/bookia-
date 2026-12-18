import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OtpField extends StatefulWidget {
  const OtpField({super.key, required this.controller, this.length = 6});

  final TextEditingController controller;
  final int length;

  @override
  State<OtpField> createState() => _OtpFieldState();
}

class _OtpFieldState extends State<OtpField> {
  final focusNode = FocusNode();

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // hidden text field
        Opacity(
          opacity: 0,
          child: TextField(
            controller: widget.controller,
            focusNode: focusNode,
            autofocus: true,
            keyboardType: TextInputType.number,
            maxLength: widget.length,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),
        ),
        GestureDetector(
          onTap: () => focusNode.requestFocus(),
          // rebuild on typing
          child: ValueListenableBuilder(
            valueListenable: widget.controller,
            builder: (context, value, _) {
              final code = value.text;
              return Row(
                children: List.generate(widget.length, (index) {
                  final filled = index < code.length;
                  return Expanded(
                    child: Container(
                      height: 60.h,
                      margin: EdgeInsets.only(
                        right: index == widget.length - 1 ? 0 : 10.w,
                      ),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColor.white,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: filled
                              ? AppColor.mainColor
                              : AppColor.outlineGray,
                        ),
                      ),
                      child: Text(
                        filled ? code[index] : "",
                        style: AppTextStyle.dmRegular16.copyWith(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColor.black,
                        ),
                      ),
                    ),
                  );
                }),
              );
            },
          ),
        ),
      ],
    );
  }
}
