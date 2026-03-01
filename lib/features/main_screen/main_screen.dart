import 'package:e_commercy/core/dependencyinjection/service_locator.dart';
import 'package:e_commercy/features/account_screen/account_screen.dart';
import 'package:e_commercy/features/home_screen/presentation/home_screen.dart';
import 'package:e_commercy/features/home_screen/presentation/manager/category/category_cubit.dart';
import 'package:e_commercy/features/home_screen/presentation/manager/product/product_cubit.dart';
import 'package:e_commercy/features/my_cart/my_cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/styles/app_color.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndx = 0;
  List<Widget> screens = [
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<CategoryCubit>()..getCategories()),

        BlocProvider(create: (context) => sl<ProductCubit>()..getAllProducts()),
      ],
      child: const HomeScreen(),
    ),
    const MyCartScreen(),
    const AccountScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.whiteColor,
        body: screens[currentIndx],
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(horizontal: 80.h),
          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            type: BottomNavigationBarType.fixed,
            currentIndex: currentIndx,
            selectedItemColor: AppColor.primaryColor,
            unselectedItemColor: AppColor.greyColor,
            elevation: 0,
            onTap: (value) {
              setState(() {
                currentIndx = value;
              });
            },
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.home, size: 24.sp),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart_outlined, size: 24.sp),
                label: 'Card',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.account_circle_outlined, size: 24.sp),
                label: 'Account',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
