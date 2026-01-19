import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:revive_admin/core/utilies/styles/app_text_styles.dart';

class QuantityAndProductName extends StatelessWidget {
  const QuantityAndProductName({
    super.key,
    required this.quantity,
    required this.productName,
  });

  final String quantity, productName;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "$quantity Kg ",
          style: AppTextStyles.title18Black,
        ),
        Text(
          productName.tr(),
          style: AppTextStyles.title20PrimaryColorW500,
        ),
      ],
    );
  }
}
