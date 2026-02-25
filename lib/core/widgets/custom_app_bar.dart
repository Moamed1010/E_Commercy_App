
import 'package:e_commercy/core/routing/app_router.dart';
import 'package:e_commercy/core/styles/app_color.dart';
import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:e_commercy/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => GoRouter.of(context).pushReplacementNamed(AppRouter.mainScreen),
          icon: Icon(
            Icons.arrow_back_rounded,
            color: AppColor.blackColor,
            size: 24.sp,
          ),
        ),
        const WidthSpace(100),
        Text(title, style: AppTextStyles.black32),
      ],
    );
  }
}
