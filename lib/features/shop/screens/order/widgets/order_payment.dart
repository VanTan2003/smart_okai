import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../common/widgets/list_title/section_heading.dart';
import '../../../../../utils/constanst/sizes.dart';

class PaymentDetails extends StatelessWidget {
  const PaymentDetails({required this.paymentMethod});
  final String paymentMethod;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TSectionHeading(title: 'tPaymentMethod'.tr, showActionButton: false),
        const SizedBox(height: TSizes.spaceBtwItems),
        Text(paymentMethod, style: Theme.of(context).textTheme.bodyLarge),
      ],
    );
  }
}