import 'package:e_commercy/core/styles/app_color.dart';
import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:e_commercy/core/widgets/custom_app_bar.dart';
import 'package:e_commercy/core/widgets/divider_widget.dart';
import 'package:e_commercy/core/widgets/primary_button.dart';
import 'package:e_commercy/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'widgets/my_caet_list_view.dart';

class MyCartScreen extends StatefulWidget {
  const MyCartScreen({super.key});

  @override
  State<MyCartScreen> createState() => _MyCartScreenState();
}

class _MyCartScreenState extends State<MyCartScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.whiteColor,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeightSpace(15),
              CustomAppBar(title: 'My Cart'),
              const HeightSpace(20),
              MyCartListView(),
              const HeightSpace(10),
              OrderDetails(price: '5.870', title: 'Sub-total'),
              const HeightSpace(12),
              OrderDetails(price: '0.00', title: 'VAT (%)'),
              const HeightSpace(12),
              OrderDetails(price: '80', title: 'Shipping fee'),
              const HeightSpace(12),
              DividerWidget(),
              const HeightSpace(12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total', style: AppTextStyles.black16),
                  Text('\$5,950', style: AppTextStyles.black16),
                ],
              ),
              const HeightSpace(30),
              PrimaryButton(
                onPressed: (){},
                buttonText: 'Go To Checkout',
                lastIcon: Icons.arrow_forward_sharp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OrderDetails extends StatelessWidget {
  const OrderDetails({super.key, required this.title, required this.price});
  final String title;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.grey16Regular),
        Text('\$ $price', style: AppTextStyles.black16),
      ],
    );
  }
}
