import 'package:e_commercy/features/my_cart/widgets/my_cart_product_image.dart';
import 'package:e_commercy/features/my_cart/widgets/product_info.dart';
import 'package:e_commercy/features/my_cart/widgets/product_price_and_quantaty.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/widgets/spacing_widget.dart';

class MyCardScreenItem extends StatelessWidget {
  const MyCardScreenItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 340.w,
      height: 120.h,
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffE6E6E6), width: 1),
        borderRadius: BorderRadius.circular(10.sp),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 14.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            MyCartProductImage(),
            const WidthSpace(16),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProductInfo(),
                    const WidthSpace(60),
                    InkWell(
                      onTap: () {},
                      child: Icon(
                        Icons.delete_outlined,
                        size: 20.sp,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
                const HeightSpace(18),

                ProductPriceAndQuantity(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
