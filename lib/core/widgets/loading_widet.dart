import 'package:e_commercy/core/styles/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class LoadingWidet extends StatelessWidget {
  final double? width;
  final double? height;
  const LoadingWidet({super.key, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? MediaQuery.of(context).size.width,
      height: height ?? MediaQuery.of(context).size.height,
      child: Center(
        child: LottieBuilder.asset(
          AppAssets.loadingLottie,
          width: 150.sp,
          height: 150.sp,
        ),
      ),
    );
  }
}
