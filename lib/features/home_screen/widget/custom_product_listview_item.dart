import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commercy/core/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/styles/app_text_styles.dart';
import '../../../core/widgets/spacing_widget.dart';

class CustomProductListViewItems extends StatelessWidget {
  const CustomProductListViewItems({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        GoRouter.of(context).pushNamed(AppRouter.productDetailsScreen);
      },
      child: SizedBox(
        width: 161.w,
        height: 224.h,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl:
                  'https://imgs.search.brave.com/Icd2vIHAO1CWtqC3nTYR7-6BC39i_Ea6FxArgvF2yGI/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9pbWFn/ZXMudW5zcGxhc2gu/Y29tL3Bob3RvLTE1/NjIxODMyNDEtYjkz/N2U5NTU4NWI2P2Zt/PWpwZyZxPTYwJnc9/MzAwMCZhdXRvPWZv/cm1hdCZmaXQ9Y3Jv/cCZpeGxpYj1yYi00/LjEuMCZpeGlkPU0z/d3hNakEzZkRCOE1I/eHpaV0Z5WTJoOE5u/eDhabTl2ZEhkbFlY/SjhaVzU4TUh4OE1I/eDhmREE9',
              width: 161.w,
              height: 160.h,
              fit: BoxFit.cover,
            ),
            const HeightSpace(8),
            Text(
              'shoes',
              style: AppTextStyles.black16.copyWith(
                fontFamily: GoogleFonts.dmSans().fontFamily,
              ),
            ),
            const HeightSpace(3),
            Text('\$ 1,190', style: AppTextStyles.grey12),
          ],
        ),
      ),
    );
  }
}
