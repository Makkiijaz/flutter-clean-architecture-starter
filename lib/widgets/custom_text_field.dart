import 'package:flutter/material.dart';
import '../app/theme/app_colors.dart';
import '../app/theme/text_styles.dart';
import 'custom_sized_box.dart';
import 'custom_text.dart';

class CustomLableTextField extends StatelessWidget {
  final String? lable;
  final TextEditingController? controller;
  final Function(String c)? onChanged;
  final Function(String c)? onSubmit;
  final bool? readOnly;
  final bool? isObsecure;
  final Widget? sufix;
  final Widget? prefix;
  final TextInputType? type;
  const CustomLableTextField({
    super.key,
    this.lable,
    this.controller,
    this.onChanged,
    this.readOnly,
    this.isObsecure,
    this.sufix,
    this.prefix,
    this.onSubmit,
    this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if(lable != null)
        AppText(text: lable ?? "", style: AppTextStyles.h2(context)),
        CustomSizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            keyboardType: type,
            readOnly: readOnly ?? false,
            obscureText: isObsecure ?? false,
            style: AppTextStyles.bodyLarge(context),
            decoration: InputDecoration(
              border: InputBorder.none,
              filled: true,
              fillColor: ColorPalette.secondry,
              suffix: sufix,
              prefix: prefix,
            ),
          ),
        ),
      ],
    );
  }
}
