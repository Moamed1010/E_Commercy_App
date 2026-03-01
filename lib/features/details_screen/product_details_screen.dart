import 'package:e_commercy/core/styles/app_color.dart';
import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:e_commercy/core/widgets/divider_widget.dart';
import 'package:e_commercy/core/widgets/spacing_widget.dart';
import 'package:e_commercy/features/home_screen/domain/entity/product_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/widgets/custom_app_bar.dart';
import 'widgets/price_and_add_to_card.dart';
import 'widgets/product_image.dart';
import 'widgets/rating_widget.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductEntity product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.whiteColor,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeightSpace(15),
                CustomAppBar(title: 'Details'),
                const HeightSpace(20),
                ProductImage(image: product.image),
                const HeightSpace(8),
                Text(
                  product.title ?? '',
                  style: AppTextStyles.black24.copyWith(
                    fontFamily: GoogleFonts.dmSans().fontFamily,
                  ),
                ),
                const HeightSpace(13),
                RatingWidget(
                  rate: product.rating?.rate.toString(),
                  count: product.rating?.count,
                ),
                const HeightSpace(13),
                Text(
                  product.description??'',
                  style: AppTextStyles.grey16Regular,
                ),
                const HeightSpace(50),
                const DividerWidget(),
                const HeightSpace(18),
                PriceAndAddtoCard(price: product.price??0.0,),
                const HeightSpace(24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
