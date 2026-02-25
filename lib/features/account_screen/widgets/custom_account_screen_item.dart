
import 'package:e_commercy/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/styles/app_color.dart';
import '../../../core/styles/app_text_styles.dart';

class CustomAccountScreenItem extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback ontap;
  const CustomAccountScreenItem({
    super.key,
    required this.text,
    required this.icon,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 25.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(icon, color: AppColor.blackColor, size: 24.sp),
          const WidthSpace(16),
          Text(text, style: AppTextStyles.black16),
          const Spacer(),
          InkWell(
            onTap: ontap,
            child: Icon(
              Icons.arrow_forward_ios,
              color: AppColor.blackColor,
              size: 24.sp,
            ),
          ),
        ],
      ),
    );
  }
}
