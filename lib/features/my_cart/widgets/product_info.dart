
import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

import '../../../core/widgets/spacing_widget.dart';

class ProductInfo extends StatelessWidget {
  const ProductInfo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
    
      children: [
        Text(
          'Regular Fit Slogan',
          style: AppTextStyles.black14,
        ),
        const HeightSpace(1),
        Text('Size L', style: AppTextStyles.grey12),
      ],
    );
  }
}