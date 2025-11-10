import 'package:flutter/material.dart';
import 'package:project_okai/common/widgets/shimmers/shimmer.dart';
import 'package:project_okai/utils/constanst/sizes.dart';

import '../layouts/gird_layout.dart';

class VerticalProductShimmer extends StatelessWidget {
  const VerticalProductShimmer({
    super.key,
    this.itemCount = 4,
  });

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return TGridLayout(
      itemCount: itemCount,
      itemBuilder: (_, __) =>
      const SizedBox(
        width: 180,
        child: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              TShimmerEffect(width: 180, height: 180),
              SizedBox(height: TSizes.spaceBtwItems),

              // Text
              TShimmerEffect(width: 160, height: 15),
              SizedBox(height: TSizes.spaceBtwItems / 2),
              TShimmerEffect(width: 110, height: 15),
            ],
          ),
        ),
      ),
    );
  }
}