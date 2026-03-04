import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commercy/core/routing/app_router.dart';
import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:e_commercy/core/widgets/spacing_widget.dart';
import 'package:e_commercy/features/home_screen/domain/entity/product_entity.dart'; // تأكد من المسار
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomProductListViewItems extends StatelessWidget {

  final ProductEntity productModel;

  const CustomProductListViewItems({
    super.key,
    required this.productModel,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
      
        GoRouter.of(context).pushNamed(AppRouter.productDetailsScreen,extra: productModel);
      },
      child: SizedBox(
        width: 161.w,
        height: 224.h,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded( 
              child: Hero(
                tag: productModel.image!,
                child: CachedNetworkImage(
                  imageUrl: productModel.image ?? "", 
                  width: double.infinity,
                  fit: BoxFit.contain,
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
            ),
            const HeightSpace(8),
            Text(
              productModel.title ?? "No Title", 
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.black16.copyWith(
                fontFamily: GoogleFonts.dmSans().fontFamily,
              ),
            ),
            const HeightSpace(3),
            Text(
              '\$ ${productModel.price}', 
              style: AppTextStyles.grey12,
            ),
          ],
        ),
      ),
    );
  }
}