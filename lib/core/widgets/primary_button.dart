import 'package:e_commercy/core/styles/app_color.dart';
import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrimaryButton extends StatelessWidget {
  final String? buttonText;
  final Color? buttonColor;
  final double? buttonHeight;
  final double? buttonWidth;
  final IconData? firstIcon;
  final IconData? lastIcon;
  final VoidCallback? onPressed;
  final double? borderRadius;

  const PrimaryButton({
    super.key,
    this.firstIcon,
    this.lastIcon,
    this.buttonText,
    this.buttonColor,
    this.buttonHeight,
    this.buttonWidth,
    this.onPressed,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor ?? AppColor.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
        ),
        fixedSize: Size(buttonWidth ?? 325.w, buttonHeight ?? 60.h),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (firstIcon != null) ...[
              Icon(firstIcon, color: Colors.white, size: 18.sp),
              SizedBox(width: 8.w),
            ],
            Text(buttonText ?? "", style: AppTextStyles.white16),
            if (lastIcon != null) ...[
              SizedBox(width: 8.w), 
              Icon(lastIcon, color: Colors.white, size: 18.sp),
            ],
          ],
        ),
      ),
    );
  }
}
