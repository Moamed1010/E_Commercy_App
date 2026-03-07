import 'package:e_commercy/core/dependencyinjection/service_locator.dart';
import 'package:e_commercy/core/routing/app_router.dart';
import 'package:e_commercy/core/storage_helper/storage_helper.dart';
import 'package:e_commercy/core/styles/app_color.dart';
import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:e_commercy/core/widgets/custom_app_bar.dart';
import 'package:e_commercy/core/widgets/divider_widget.dart';
import 'package:e_commercy/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'widgets/custom_account_screen_item.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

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
              CustomAppBar(title: "Account"),
              const HeightSpace(24),
              const DividerWidget(),
              const HeightSpace(20),
              CustomAccountScreenItem(
                text: "My Orders",
                icon: Icons.all_inbox_outlined,
                ontap: () {},
              ),
              Container(
                color: Color(0xffAAAAAA),
                width: double.infinity,
                height: 8.h,
              ),
              CustomAccountScreenItem(
                text: "My Details",
                icon: Icons.person_outline,
                ontap: () {},
              ),
              const DividerWidget(),
              CustomAccountScreenItem(
                text: "Address Book",
                icon: Icons.home_outlined,
                ontap: () {
                  GoRouter.of(context).pushNamed(AppRouter.addressScreen);
                },
              ),
              const DividerWidget(),
              CustomAccountScreenItem(
                text: "FAQs",
                icon: Icons.help_outline,
                ontap: () {},
              ),
              const DividerWidget(),
              CustomAccountScreenItem(
                text: "Help Center",
                icon: Icons.headset_mic,
                ontap: () {},
              ),
              Container(
                color: Color(0xffE6E6E6),
                width: double.infinity,
                height: 8.h,
              ),
              const HeightSpace(100),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      showDilog(context);
                    },
                    child: Transform.flip(
                      flipX: true,
                      child: Icon(
                        Icons.logout,
                        color: AppColor.redColor,
                        size: 24.sp,
                      ),
                    ),
                  ),
                  const WidthSpace(16),
                  Text(
                    "Logout",
                    style: AppTextStyles.black16.copyWith(
                      color: AppColor.redColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

showDilog(context) {
  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text("Logout"),
        content: Text("Are you sure you want to logout"),
        actions: [
          TextButton(onPressed: () {
            GoRouter.of(context).pop();
          }, child: Text("Cancel")),
          TextButton(
            onPressed: () async {
              await sl<StorageHelper>().removeToken();
              if (context.mounted) {
                GoRouter.of(context).goNamed(AppRouter.loginScreen);
              }
            },
            child: Text("Logout"),
          ),
        ],
      );
    },
  );
}
