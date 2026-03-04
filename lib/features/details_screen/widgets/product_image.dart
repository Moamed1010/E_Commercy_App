import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductImage extends StatelessWidget {
  final String? image;
  const ProductImage({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: image!,
      child: CachedNetworkImage(
        height: 341.h,
        width: 341.w,
        imageUrl: image ?? '',
      ),
    );
  }
}
