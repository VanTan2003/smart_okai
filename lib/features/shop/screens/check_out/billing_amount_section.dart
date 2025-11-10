import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart'; // Thêm import cho thư viện intl
import 'package:project_okai/features/shop/controllers/cart_controller.dart';
import '../../../../utils/constanst/colors.dart';
import '../../../../utils/constanst/sizes.dart';

class TBillingAmountSection extends StatelessWidget {
  const TBillingAmountSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;

    return Obx(
          () {
        final subTotal = cartController.selectedCartPrice;

        final shippingFee = 50000.0;

        final orderTotal = subTotal + shippingFee;

        final currencyFormatter = NumberFormat.decimalPattern('vi_VN');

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

            const SizedBox(height: TSizes.spaceBtwItems / 2),

            const Divider(),

            const SizedBox(height: TSizes.spaceBtwItems / 2),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('tOrderTotal'.tr, style: Theme.of(context).textTheme.titleMedium),
                Text('${currencyFormatter.format(orderTotal)}đ', style: Theme.of(context).textTheme.titleLarge!.copyWith(color: TColors.error)),
              ],
            ),
            const SizedBox(height: TSizes.spaceBtwItems / 2),
          ],
        );
      },
    );
  }
}