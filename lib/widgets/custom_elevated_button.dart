import 'package:flutter/material.dart';
import 'package:kickstarter/widgets/custom_sized_box.dart' show CustomSizedBox;
import 'package:kickstarter/widgets/custom_text.dart' show AppText;

import '../app/theme/app_colors.dart';
import '../app/theme/text_styles.dart';

class CustomElevatedButton extends StatelessWidget {
  final Function()? onTap;
  final String text;
  final Widget? icon;
  const CustomElevatedButton({
    super.key,
    this.onTap,
    required this.text,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF004CB3),
        foregroundColor: const Color(0xFF004CB3),
        shadowColor: const Color(0xFF004CB3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        minimumSize: const Size.fromHeight(54),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AppText(
            text: text,
            style: AppTextStyles.bodyLarge(
              context,
            ).copyWith(color: ColorPalette.white),
          ),
          CustomSizedBox(width: 10),
          icon ?? SizedBox(),
        ],
      ),
    );
  }
}
