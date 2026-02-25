import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/widgets/spacing_widget.dart';

class RatingWidget extends StatelessWidget {
  const RatingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(Icons.star, color: Color(0xffFFA928), size: 17.sp),
        WidthSpace(2),
        Text('4.0/5', style: AppTextStyles.black16),
        WidthSpace(2),
        Text('(45 reviews)', style: AppTextStyles.grey16),
      ],
    );
  }
}
