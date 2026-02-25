import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({super.key});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      height: 300.h,
      width: 340.w,
      imageUrl:
          'https://imgs.search.brave.com/Icd2vIHAO1CWtqC3nTYR7-6BC39i_Ea6FxArgvF2yGI/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9pbWFn/ZXMudW5zcGxhc2gu/Y29tL3Bob3RvLTE1/NjIxODMyNDEtYjkz/N2U5NTU4NWI2P2Zt/PWpwZyZxPTYwJnc9/MzAwMCZhdXRvPWZv/cm1hdCZmaXQ9Y3Jv/cCZpeGxpYj1yYi00/LjEuMCZpeGlkPU0z/d3hNakEzZkRCOE1I/eHpaV0Z5WTJoOE5u/eDhabTl2ZEhkbFlY/SjhaVzU4TUh4OE1I/eDhmREE9',
      fit: BoxFit.cover,
    );
  }
}
