import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:e_commercy/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAddressScreenItem extends StatelessWidget {
  const CustomAddressScreenItem({
    super.key,
    this.isDefault = false,
    required this.title,
    required this.address,
  });

  final String title;
  final String address;
  final bool isDefault;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      width: 340.w,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.sp),
        border: Border.all(color: const Color(0xffE6E6E6), width: 1),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 13.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.location_on_outlined,
            size: 24.sp,
            color: const Color(0xff999999),
          ),
          const WidthSpace(11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Text(title, style: AppTextStyles.black14),
                    if (isDefault) ...[
                      const WidthSpace(8),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6.w,
                          vertical: 2.h,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6.r),
                          color: const Color(0xffE6E6E6),
                        ),
                        child: Text(
                          'Default',
                          style: AppTextStyles.grey12.copyWith(
                            color: const Color(0xff1A1A1A),
                            fontSize: 10.sp,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const HeightSpace(4),
                Text(
                  address,
                  style: AppTextStyles.grey16Regular,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
