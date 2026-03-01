import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:e_commercy/core/widgets/custom_app_bar.dart';
import 'package:e_commercy/core/widgets/divider_widget.dart';
import 'package:e_commercy/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/styles/app_color.dart';
import 'widgets/custom_addree_screen_item.dart';

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.whiteColor,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeightSpace(15),
              CustomAppBar(title: 'Address'),
              const HeightSpace(24),
              const DividerWidget(),
              const HeightSpace(20),
              Text('Saved Address', style: AppTextStyles.black16),
              const HeightSpace(14),

              const CustomAddressScreenItem(
                title: 'Home',
                address: '925 S Chugach St #APT 10, Alaska 99645, USA',
                isDefault: true,
              ),
              const CustomAddressScreenItem(
                title: 'Office',
                address: '2438 6th Ave, Ketchikan, Alaska 99901, USA',
              ),
              const CustomAddressScreenItem(
                title: 'Apartment',
                address: '2551 Vista Dr #B301, Juneau, Alaska 99801, USA',
              ),
              const CustomAddressScreenItem(
                title: 'Parent’s House',
                address: '4821 Ridge Top Cir, Anchorage, Alaska 99508, USA',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
