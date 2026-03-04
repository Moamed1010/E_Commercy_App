import 'package:e_commercy/core/dependencyinjection/service_locator.dart';
import 'package:e_commercy/core/routing/app_router.dart';
import 'package:e_commercy/features/account_screen/account_screen.dart';
import 'package:e_commercy/features/address_screen/address_screen.dart';
import 'package:e_commercy/features/details_screen/product_details_screen.dart';
import 'package:e_commercy/features/home_screen/domain/entity/product_entity.dart';
import 'package:e_commercy/features/home_screen/presentation/home_screen.dart';

import 'package:e_commercy/features/login_screen/presentation/manager/login_cubit/login_cubit.dart';
import 'package:e_commercy/features/login_screen/presentation/screen/login_screen.dart';
import 'package:e_commercy/features/main_screen/main_screen.dart';
import 'package:e_commercy/features/my_cart/my_cart_screen.dart';
import 'package:e_commercy/features/register_screen/persentation/manger/register_cubit.dart';
import 'package:e_commercy/features/register_screen/persentation/register_screen.dart';
import 'package:e_commercy/features/spalsh_screen/splash_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class RouterGenerator {
  static GoRouter createRouter() {
    return GoRouter(
      initialLocation: AppRouter.splashScreen,
      routes: [
        GoRoute(
          path: AppRouter.splashScreen,
          name: AppRouter.splashScreen,
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: AppRouter.loginScreen,
          name: AppRouter.loginScreen,
          builder: (context, state) {
            return BlocProvider(
              create: (context) => sl<LoginCubit>(),
              child: LoginScreen(),
            );
          },
        ),
        GoRoute(
          path: AppRouter.signUpScreen,
          name: AppRouter.signUpScreen,
          builder: (context, state) {
            return BlocProvider(
              create: (context) => sl<RegisterCubit>(),
              child: RegisterScreen(),
            );
          },
        ),
        GoRoute(
          path: AppRouter.mainScreen,
          name: AppRouter.mainScreen,
          builder: (context, state) {
            return const MainScreen();
          },
        ),

        GoRoute(
          path: AppRouter.homeScreen,
          name: AppRouter.homeScreen,
          builder: (context, state) {
            // شيلنا const لأن sl() مش constant
            return const HomeScreen();
          },
        ),
        GoRoute(
          path: AppRouter.productDetailsScreen,
          name: AppRouter.productDetailsScreen,
          builder: (context, state) {
            ProductEntity product = state.extra as ProductEntity;
            return ProductDetailsScreen(product: product);
          },
        ),
        GoRoute(
          path: AppRouter.myCardScreen,
          name: AppRouter.myCardScreen,
          builder: (context, state) {
            return const MyCartScreen();
          },
        ),
        GoRoute(
          path: AppRouter.accountScreen,
          name: AppRouter.accountScreen,
          builder: (context, state) {
            return const AccountScreen();
          },
        ),
        GoRoute(
          path: AppRouter.addressScreen,
          name: AppRouter.addressScreen,
          builder: (context, state) {
            return const AddressScreen();
          },
        ),
      ],
    );
  }
}
