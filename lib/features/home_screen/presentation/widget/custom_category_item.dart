import 'package:e_commercy/core/styles/app_color.dart';
import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCategoryItem extends StatelessWidget {
  final String title;
  final VoidCallback? ontap;
  final bool? isSelected;
  const CustomCategoryItem({
    super.key,
    required this.title,
    this.ontap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(end: 24.w),
      child: InkWell(
        borderRadius: BorderRadius.circular(56.r),
        onTap: ontap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xffE6E6E6), width: 1),
            borderRadius: BorderRadius.circular(10.r),
            color: isSelected == true
                ? AppColor.primaryColor
                : Colors.transparent,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 7.w),
            child: Text(title, style: AppTextStyles.black16),
          ),
        ),
      ),
    );
  }
}
