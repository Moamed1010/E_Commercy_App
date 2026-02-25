

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/styles/app_color.dart';

class CounterBotton extends StatelessWidget {
  const CounterBotton({super.key, required this.icon, this.onTap});
  final IconData icon;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 24.w,
        height: 24.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3.sp),
          border: Border.all(color: Color(0xffCCCCCC), width: 1),
        ),
        child: Icon(icon, color: AppColor.blackColor, size: 18.sp),
      ),
    );
  }
}
