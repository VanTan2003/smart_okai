import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constanst/colors.dart';
import '../../../../utils/constanst/responsive_size.dart'; // Import TResponsiveSize
import '../../../../utils/constanst/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../icons/t_circular_icon.dart';

class TProductQuantityWithAddRemoveButton extends StatelessWidget {
  const TProductQuantityWithAddRemoveButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    final dark = THelperFunctions.isDarkMode(context);
    return Row(
      children: [
        TCirculaIcon(
          icon: Iconsax.minus,
          width: TResponsiveSize.getSpacing(32), // Responsive width
          height: TResponsiveSize.getSpacing(32), // Responsive height
          size: TResponsiveSize.getSpacing(TSizes.md), // Responsive icon size
          color: dark ? TColors.white : TColors.black,
          backgroundColor: dark ? TColors.grey : TColors.light,
        ),
        SizedBox(width: TResponsiveSize.getSpacing(TSizes.spaceBtwItems)), // Responsive spacing
        Text(
          '2',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontSize: TResponsiveSize.getFontSize(14), // Responsive font size
          ),
        ),
        SizedBox(width: TResponsiveSize.getSpacing(TSizes.spaceBtwItems)), // Responsive spacing
        TCirculaIcon(
          icon: Iconsax.add,
          width: TResponsiveSize.getSpacing(32), // Responsive width
          height: TResponsiveSize.getSpacing(32), // Responsive height
          size: TResponsiveSize.getSpacing(TSizes.md), // Responsive icon size
          color: TColors.white,
          backgroundColor: TColors.primary,
        ),
      ],
    );
  }
}