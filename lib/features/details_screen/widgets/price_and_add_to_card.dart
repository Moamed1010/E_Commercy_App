import 'package:e_commercy/core/routing/app_router.dart';
import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:e_commercy/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/primary_button.dart';

class PriceAndAddtoCard extends StatelessWidget {
  final double price;
  const PriceAndAddtoCard({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(price.toString(), style: AppTextStyles.grey16Regular),
            Text('\$ ${price.toString()}', style: AppTextStyles.black24),
          ],
        ),
        WidthSpace(16),
        Expanded(
          child: PrimaryButton(
            buttonWidth: 260,
            onPressed: () {
              GoRouter.of(context).goNamed(AppRouter.myCardScreen);
            },
            buttonText: 'Add to Cart',
            firstIcon: Icons.shopping_bag_outlined,
          ),
        ),
      ],
    );
  }
}
