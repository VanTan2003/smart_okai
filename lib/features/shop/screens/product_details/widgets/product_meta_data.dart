import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:project_okai/common/widgets/texts/product_title_text.dart';
import 'package:project_okai/common/widgets/texts/t_product_price_text.dart';
import 'package:project_okai/features/shop/models/product_model.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/utils/constanst/sizes.dart';

import '../../../../../common/widgets/texts/product_title_text_name.dart';

class TProductMetaData extends StatelessWidget {
  const TProductMetaData({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {

    final discountPercentage = product.sale;

    final displayPrice = discountPercentage > 0
        ? product.price * (1 - discountPercentage / 100)
        : product.price.toDouble();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (discountPercentage > 0)
              TRoundedContainer(
                radius: TSizes.sm,
                backgroundColor: TColors.secondary.withOpacity(0.8),
                padding: const EdgeInsets.symmetric(
                    horizontal: TSizes.sm, vertical: TSizes.xs),
                child: Text(
                  '-$discountPercentage%',
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge!
                      .apply(color: TColors.black),
                ),
              ),

            if (discountPercentage > 0) const SizedBox(width: TSizes.spaceBtwItems),

            if (product.sale > 0)
              Text(
                '${product.price}'.tr,
                style: Theme.of(context).textTheme.titleSmall!.apply(
                  decoration: TextDecoration.lineThrough,
                  color: TColors.darkGrey,
                ),
              ),

            if (product.sale > 0) const SizedBox(width: TSizes.spaceBtwItems),

            TProductPriceText(price: displayPrice, isLarge: true),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems / 1.6),

        TProductTitleTextName(title: product.getLocalizedName()),
        const SizedBox(height: TSizes.spaceBtwItems/1.6),

        Row(
          children: [
            TProductTitleText(title: 'tStatus'.tr),
            const SizedBox(width: TSizes.spaceBtwItems),
            Text(
              product.stock > 0 ? 'in_stock'.tr : 'out_of_stock'.tr,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems / 2),
      ],
    );
  }
}
