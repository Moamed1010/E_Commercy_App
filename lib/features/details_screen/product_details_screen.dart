import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:e_commercy/core/widgets/divider_widget.dart';
import 'package:e_commercy/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/widgets/custom_app_bar.dart';
import 'widgets/price_and_add_to_card.dart';
import 'widgets/product_image.dart';
import 'widgets/rating_widget.dart';



class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeightSpace(15),
              CustomAppBar(title: 'Details',),
              const HeightSpace(20),
              ProductImage(),
              const HeightSpace(8),
              Text(
                'Fit Polo T Shirt',
                style: AppTextStyles.black24.copyWith(
                  fontFamily: GoogleFonts.dmSans().fontFamily,
                ),
              ),
              const HeightSpace(13),
              RatingWidget(),
              const HeightSpace(13),
              Text(
                'Blue T Shirt . Good for All Men and Suits for All of Them.Blue T Shirt . Good for All Men and Suits for All of Them',
                style: AppTextStyles.grey16Regular,
              ),
              const Spacer(),
              const DividerWidget(),
              const HeightSpace(18),
              PriceAndAddtoCard(),
              const HeightSpace(24),
            ],
          ),
        ),
      ),
    );
  }
}
