import 'package:adaptive_screen_utils/adaptive_screen_utils.dart';
import 'package:e_commercy/core/styles/app_color.dart';
import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:e_commercy/core/widgets/spacing_widget.dart';
import 'package:e_commercy/features/home_screen/presentation/manager/category/category_cubit.dart';
import 'package:e_commercy/features/home_screen/presentation/manager/product/product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'widget/custom_category_item.dart';
import 'widget/products_grid_view.dart';
import 'widget/search_row.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.whiteColor,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeightSpace(15),
              Text("Discover", style: AppTextStyles.black32),
              const HeightSpace(16),
              const SearchRow(),
              const HeightSpace(24),

              SizedBox(
                height: 40.h,
                child: BlocBuilder<CategoryCubit, CategoryState>(
                  builder: (context, state) {
                    if (state is CategoryLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is CategorySuccess) {
                      List<String> categories = ['All', ...state.categories];
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        itemCount: categories.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 4.w),
                            child: CustomCategoryItem(
                              title:
                                  categories[index][0].toUpperCase() +
                                  categories[index].substring(1),
                              isSelected: selectedIndex == index,
                              ontap: () {
                                setState(() {
                                  selectedIndex = index;
                                });

                                if (index == 0) {
                                  context.read<ProductCubit>().getAllProducts();
                                } else {
                                  context
                                      .read<ProductCubit>()
                                      .getProductsByCategory(categories[index]);
                                }
                              },
                            ),
                          );
                        },
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ),

              const HeightSpace(24),

              Expanded(
                child: BlocBuilder<ProductCubit, ProductState>(
                  builder: (context, state) {
                    if (state is ProductLoading) {
                      return Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: 6,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 20.h,
                                crossAxisSpacing: 18.w,
                                childAspectRatio: 0.7,
                              ),
                          itemBuilder: (context, index) {
                            return Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                            );
                          },
                        ),
                      );
                    } else if (state is ProductFailure) {
                      return Center(child: Text(state.errMessage));
                    } else if (state is ProductSuccess) {
                      return ProductsGridView(products: state.products);
                    }
                    return const SizedBox();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
