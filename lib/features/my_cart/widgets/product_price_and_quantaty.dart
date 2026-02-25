import 'package:e_commercy/features/my_cart/widgets/counter_botton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/styles/app_text_styles.dart';
import '../../../core/widgets/spacing_widget.dart';

class ProductPriceAndQuantity extends StatelessWidget {
  const ProductPriceAndQuantity({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text('\$ 1,190', style: AppTextStyles.black14),
        const WidthSpace(80),
        CounterBotton(icon: Icons.horizontal_rule, onTap: () {}),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 9.w),
          child: Text('2', style: AppTextStyles.black16),
        ),
        CounterBotton(icon: Icons.add, onTap: () {}),
      ],
    );
  }
}
