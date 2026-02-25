
import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomRichText extends StatelessWidget {
  final String text;
  final String actionText;
  final VoidCallback? onTap;
  const CustomRichText({
    super.key,
    required this.text,
    required this.actionText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: InkWell(
        onTap: onTap,
        child: RichText(
          text: TextSpan(
            text: text,
            style: AppTextStyles.grey16,
            children: [
              TextSpan(
                text: actionText,
                style: AppTextStyles.black16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}