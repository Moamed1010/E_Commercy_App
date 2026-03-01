

import 'package:e_commercy/core/widgets/custom_textt_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/styles/app_color.dart';


class SearchRow extends StatelessWidget {
  const SearchRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomTextField(
          width: 280.w,
          hintText: 'Search For clothes... ',
          prefixIcon: Icon(
            Icons.search_outlined,
            color: AppColor.greyColor,
            size: 20.sp,
          ),
        ),
        const Spacer(),
        Container(
          width: 52.w,
          height: 52.h,
          decoration: BoxDecoration(
            color: AppColor.primaryColor,
            borderRadius: BorderRadius.circular(10.sp),
          ),
          child: RotatedBox(
            quarterTurns: 1,
            child: Icon(
              Icons.tune,
              color: AppColor.whiteColor,
              size: 24.sp,
            ),
          ),
        ),
      ],
    );
  }
}
