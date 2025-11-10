import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../utils/constanst/colors.dart';
import '../../../../../utils/constanst/sizes.dart';
import '../../../models/order_model.dart';

class BillingDetails extends StatelessWidget {
  const BillingDetails({required this.order});
  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.decimalPattern('vi_VN');
    const shippingFee = 50000.0;
    final subTotal = order.totalAmount - shippingFee;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('tSubtotal'.tr, style: Theme.of(context).textTheme.bodyMedium),
            Text('${currencyFormatter.format(subTotal)}đ', style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: TColors.error)),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems / 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('tShippingFee'.tr, style: Theme.of(context).textTheme.bodyMedium),
            Text('${currencyFormatter.format(shippingFee)}đ', style: Theme.of(context).textTheme.labelLarge!.copyWith(color: TColors.error)),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems / 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('tOrderTotal'.tr, style: Theme.of(context).textTheme.titleMedium),
            Text('${currencyFormatter.format(order.totalAmount)}đ', style: Theme.of(context).textTheme.titleLarge!.copyWith(color: TColors.error)),
          ],
        ),
      ],
    );
  }
}