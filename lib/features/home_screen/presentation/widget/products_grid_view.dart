import 'package:e_commercy/core/styles/app_color.dart';
import 'package:e_commercy/features/home_screen/domain/entity/product_entity.dart';
import 'package:e_commercy/features/home_screen/presentation/manager/product/product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'custom_product_listview_item.dart';

class ProductsGridView extends StatelessWidget {
  final List<ProductEntity> products;

  const ProductsGridView({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColor.primaryColor,
      backgroundColor: AppColor.whiteColor,
      onRefresh: () async {
        context.read<ProductCubit>().getAllProducts();
      },
      child: AnimationLimiter(
        child: GridView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 20.h,
            crossAxisSpacing: 18.w,
            childAspectRatio: 0.7,
          ),
          itemBuilder: (context, index) {
            return AnimationConfiguration.staggeredList(
              position: index,
              duration: const Duration(milliseconds: 500),

              child: SlideAnimation(
                verticalOffset: 450.0,
                child: FadeInAnimation(
                  child: CustomProductListViewItems(
                    productModel: products[index],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
