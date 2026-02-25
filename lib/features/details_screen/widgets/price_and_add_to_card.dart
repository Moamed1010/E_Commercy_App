
import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:e_commercy/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';

import '../../../core/widgets/primary_button.dart';

class PriceAndAddtoCard extends StatelessWidget {
  const PriceAndAddtoCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('price', style: AppTextStyles.grey16Regular),
            Text('\$ 1,190', style: AppTextStyles.black24),
          ],
        ),
        WidthSpace(16),
        PrimaryButton(
          buttonWidth: 260,
          onPressed: (){},
          buttonText: 'Add to Cart',
          firstIcon: Icons.shopping_bag_outlined,
        ),
      ],
    );
  }
}