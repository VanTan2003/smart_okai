import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../common/widgets/list_title/section_heading.dart';
import '../../../../../utils/constanst/sizes.dart';
import '../../../../personalization/models/address_model.dart';
import '../../../models/order_model.dart';

class ShippingAddressDetails extends StatelessWidget {
  const ShippingAddressDetails({super.key, required this.order});
  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    final AddressModel address = order.address!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TSectionHeading(
            title: 'tShippingAddress'.tr,showActionButton: false),
        const SizedBox(height: TSizes.spaceBtwItems),
        Text(address.name, style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: TSizes.spaceBtwItems / 2),
        Row(
          children: [
            const Icon(Iconsax.call, size: 16),
            const SizedBox(width: TSizes.spaceBtwItems / 2),
            Text(address.phoneNumber, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems / 2),
        Row(
          children: [
            const Icon(Iconsax.location, size: 16),
            const SizedBox(width: TSizes.spaceBtwItems / 2),
            Expanded(child: Text(address.toString(), style: Theme.of(context).textTheme.bodyMedium, softWrap: true)),
          ],
        ),
      ],
    );
  }
}