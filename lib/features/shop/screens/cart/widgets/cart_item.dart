import 'package:flutter/material.dart';
import 'package:project_okai/common/widgets/images/t_rounded_image.dart';
import 'package:project_okai/features/shop/controllers/cart_controller.dart';
import '../../../../../utils/constanst/colors.dart';
import 'package:project_okai/utils/constanst/sizes.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

import '../../../models/cart_item_model.dart';
import 'cart_add_and_remove_item.dart';

class TCartItem extends StatelessWidget {
  const TCartItem({
    super.key,
    required this.item,
    this.showButtonAddAndRemove = true,
  });

  final CartItemModel item;
  final bool showButtonAddAndRemove;

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    final isDark = THelperFunctions.isDarkMode(context);

    final screenWidth = MediaQuery.of(context).size.width;

    final double titleFontSize = screenWidth < 360 ? 12 : 14;
    final double priceFontSize = screenWidth < 360 ? 12 : 14;

    final double buttonSize = screenWidth < 360 ? 26 : 30;
    final double iconSize = screenWidth < 360 ? 16 : 18;

    return Row(
      children: [
        TRoundedImage(
          imageUrl: item.image ?? '',
          isNetworkImage: true,
          width: screenWidth * 0.15,
          height: screenWidth * 0.15,
          padding: const EdgeInsets.all(TSizes.sm),
          backgroundColor: isDark ? TColors.darkerGrey : TColors.grey,
        ),
        const SizedBox(width: TSizes.spaceBtwItems),

        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.getLocalizedName(),
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),

              if (showButtonAddAndRemove)
                Row(
                  children: [
                    Text(
                      THelperFunctions.formatCurrency(item.price),
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontSize: priceFontSize,
                        color: TColors.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),

                    TCartAddAndRemoveItem(
                      width: buttonSize,
                      height: buttonSize,
                      iconSize: iconSize,
                      quantity: item.quantity,
                      addBackgroundColor: TColors.dashboardAppbarBackground,
                      removeForegroundColor: isDark ? TColors.white : TColors.black,
                      removeBackgroundColor: isDark ? TColors.darkerGrey : TColors.grey,
                      add: () => controller.addOneToCartItem(item),
                      remove: () => controller.removeOneFromCartItem(item),
                      onUpdateQuantity: (newQuantity) => controller.updateCartItemQuantity(item, newQuantity),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}
