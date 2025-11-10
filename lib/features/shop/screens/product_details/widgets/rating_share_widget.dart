import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/features/shop/models/product_model.dart'; // Thay đổi: Import model

import '../../../../../utils/constanst/sizes.dart';

class TRatingAndShare extends StatelessWidget {
  const TRatingAndShare({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        /// Rating
        Row(
          children: [
            const Icon(Iconsax.star5, color: Colors.amber, size: 24),
            const SizedBox(width: TSizes.spaceBtwItems / 2),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: product.ratingSummary.average.toStringAsFixed(1),
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  TextSpan(text: ' (${product.ratingSummary.totalCount})'),
                ],
              ),
            ),
          ],
        ),

        /// Share button
        IconButton(onPressed: () {}, icon: const Icon(Icons.share, size: TSizes.iconMd))
      ],
    );
  }
}