import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/widgets/spacing_widget.dart';

class RatingWidget extends StatelessWidget {
  final String? rate;
  final int? count;
  const RatingWidget({super.key, required this.rate,  required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(Icons.star, color: Color(0xffFFA928), size: 17.sp),
        WidthSpace(2),
        Text('$rate/5', style: AppTextStyles.black16),
        WidthSpace(2),
        Text('({$count} reviews)', style: AppTextStyles.grey16),
      ],
    );
  }
}
