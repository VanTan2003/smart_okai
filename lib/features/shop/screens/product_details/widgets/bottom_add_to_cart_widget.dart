import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/icons/t_circular_icon.dart';
import '../../../../../utils/constanst/colors.dart';
import '../../../../../utils/constanst/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../../../../utils/popups/loader.dart';
import '../../../../shop/controllers/cart_controller.dart';
import '../../../../shop/models/product_model.dart';
import '../../check_out/check_out.dart';

class TBottomAddToCart extends StatelessWidget {
  const TBottomAddToCart({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    controller.productQuantityInCart.value = 1;
    final dark = THelperFunctions.isDarkMode(context);
    double responsiveWidth(BuildContext context, double factor) {
      final screenWidth = MediaQuery.of(context).size.width;
      return screenWidth * factor;
    }

    double responsiveFontSize(BuildContext context, double factor) {
      final screenWidth = MediaQuery.of(context).size.width;
      return screenWidth * factor;
    }
    // responsive sizes
    final iconSize = responsiveWidth(context, 0.1);
    final buttonWidth = responsiveWidth(context, 0.25);
    final fontSize = responsiveFontSize(context, 0.04);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: TSizes.defaultSpace,
        vertical: TSizes.defaultSpace / 2,
      ),
      decoration: BoxDecoration(
        color: dark ? TColors.darkerGrey : TColors.light,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(TSizes.cardRadiusLg),
          topRight: Radius.circular(TSizes.cardRadiusLg),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // QUANTITY CONTROLS
          Row(
            children: [
              TCirculaIcon(
                icon: Iconsax.minus,
                backgroundColor: TColors.darkGrey,
                width: iconSize,
                height: iconSize,
                color: TColors.white,
                onPressed: () {
                  if (controller.productQuantityInCart.value > 1) {
                    controller.productQuantityInCart.value -= 1;
                  }
                },
              ),
              const SizedBox(width: TSizes.spaceBtwItems),
              Obx(
                    () => Text(
                  controller.productQuantityInCart.value.toString(),
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontSize: fontSize),
                ),
              ),
              const SizedBox(width: TSizes.spaceBtwItems),
              TCirculaIcon(
                icon: Iconsax.add,
                backgroundColor: TColors.black,
                width: iconSize,
                height: iconSize,
                color: TColors.white,
                onPressed: () {
                  final currentQuantity = controller.productQuantityInCart.value;
                  final productStock = product.stock;

                  if (currentQuantity < productStock) {
                    controller.productQuantityInCart.value += 1;
                  } else {
                    TLoaders.warningSnackBar(
                      title: 'tAttention'.tr,
                      message: 'tMaxQuantityReached'.tr,
                    );
                  }
                },
              ),
            ],
          ),

          // ADD TO CART & CHECKOUT BUTTONS
          Row(
            children: [
              SizedBox(
                width: buttonWidth,
                child: ElevatedButton(
                  onPressed: () => controller.addToCart(product),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: TColors.black,
                    foregroundColor: TColors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text(
                    'tAddToCart'.tr,
                    style: TextStyle(fontSize: fontSize),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              const SizedBox(width: TSizes.spaceBtwItems),
              SizedBox(
                width: buttonWidth,
                child: ElevatedButton(
                  onPressed: () async {
                    // ✅ logic checkout giữ nguyên
                    final quantityToBuy = controller.productQuantityInCart.value;

                    if (quantityToBuy < 1) {
                      TLoaders.customToast(message: 'tPleaseSelectQuantity'.tr);
                      return;
                    }
                    if (product.stock < quantityToBuy) {
                      TLoaders.warningSnackBar(
                        title: 'Notification11'.tr,
                        message: 'tQuantityExceedsStock'.tr,
                      );
                      return;
                    }

                    final itemInCart = controller.cartItems.firstWhereOrNull(
                          (p) => p.productId == product.id,
                    );

                    int? originalQuantity;
                    if (itemInCart != null) {
                      originalQuantity = itemInCart.quantity;
                    }

                    if (itemInCart != null) {
                      itemInCart.quantity = quantityToBuy;
                    } else {
                      controller.addToCart(product);
                    }

                    final itemToCheckout = controller.cartItems.firstWhereOrNull(
                          (p) => p.productId == product.id,
                    );

                    if (itemToCheckout != null) {
                      for (var item in controller.cartItems) {
                        if (item.productId != product.id) {
                          item.isSelected = false;
                        }
                      }
                      itemToCheckout.isSelected = true;
                      controller.cartItems.refresh();

                      await Get.to(() => const CheckoutScreen());

                      final itemAfterCheckout = controller.cartItems.firstWhereOrNull(
                            (p) => p.productId == product.id,
                      );
                      if (itemAfterCheckout != null && originalQuantity != null) {
                        itemAfterCheckout.quantity = originalQuantity;
                        controller.cartItems.refresh();
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text(
                    'tCheckout'.tr,
                    style: TextStyle(fontSize: fontSize),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
