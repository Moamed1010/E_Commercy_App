import 'package:e_commercy/core/dependencyinjection/service_locator.dart';
import 'package:e_commercy/core/routing/app_router.dart';
import 'package:e_commercy/core/storage_helper/storage_helper.dart';
import 'package:e_commercy/core/styles/app_assets.dart';
import 'package:e_commercy/core/styles/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;
  @override
  void initState() {
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    animation = CurvedAnimation(parent: controller, curve: Curves.easeOut);
    waitAnimtionAndNavigate();
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> waitAnimtionAndNavigate() async {
    await Future.delayed(const Duration(seconds: 4));
    sl<StorageHelper>().getToken().then((value) {
      if (value != null && value.isNotEmpty) {
        // ignore: use_build_context_synchronously
        GoRouter.of(context).pushReplacementNamed(AppRouter.mainScreen);
      } else {
        // ignore: use_build_context_synchronously
        GoRouter.of(context).pushReplacementNamed(AppRouter.loginScreen);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.whiteColor,
        body: Center(
          child: ScaleTransition(
            scale: animation,
            child: Image.asset(AppAssets.logo, width: 200.w, height: 200.h),
          ),
        ),
      ),
    );
  }
}
