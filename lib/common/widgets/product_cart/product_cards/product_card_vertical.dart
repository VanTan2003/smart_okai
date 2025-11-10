import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/features/shop/models/cart_item_model.dart';
import 'package:project_okai/features/shop/models/product_model.dart';

import '../../../../features/shop/controllers/cart_controller.dart';
import '../../../../features/shop/screens/product_details/product_details.dart';
import '../../../../utils/constanst/colors.dart';
import '../../../../utils/constanst/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../../styles/shadows_theme.dart';
import '../../custom_shapes/containers/rounded_container.dart';
import '../../images/t_rounded_image.dart';
import '../../texts/product_title_text.dart';
import '../../texts/t_product_price_text.dart';
import '../favourite_icon/favourite_icon.dart';

class TProductCardVertical extends StatelessWidget {
  const TProductCardVertical({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    final dark = THelperFunctions.isDarkMode(context);

    final discountPercentage = product.sale;

    final displayPrice = discountPercentage > 0
        ? product.price * (1 - discountPercentage / 100)
        : product.price.toDouble();

    return GestureDetector(
      onTap: () => Get.to(() => ProductDetail(product: product)),
      child: Container(
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [TShadowStyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(TSizes.productImageRadius),
          color: dark ? TColors.darkerGrey : TColors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// -- Thumbnail --
            TRoundedContainer(
              backgroundColor: dark ? TColors.darkerGrey : TColors.grey,
              child: Stack(
                children: [
                  /// -- Image --
                  LayoutBuilder(
                    builder: (context, constraints) {
                      return SizedBox(
                        width: double.infinity,
                        height: constraints.maxWidth, // vuông: cao = rộng
                        child: TRoundedImage(
                          imageUrl: product.images.isNotEmpty ? product.images[0] : '',
                          isNetworkImage: true,
                          applyImageRadius: true,
                          backgroundColor: dark ? TColors.darkerGrey : TColors.grey,
                          fit: BoxFit.cover, // cắt ảnh vừa khung
                        ),
                      );
                    },
                  ),

                  /// -- Sale Tag --
                  if (product.sale > 0)
                    Positioned(
                      top: 12,
                      child: TRoundedContainer(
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
                    ),

                  /// -- Favourite Icon --
                  Positioned(
                    top: 0,
                    right: 0,
                    child: TFavouriteIcon(productId: product.id),
                  ),
                ],
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwItems),

            /// -- Details --
            Padding(
              padding: const EdgeInsets.only(left: TSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TProductTitleText(
                    title: product.getLocalizedName(),
                    smallSize: true,
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems),
                ],
              ),
            ),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// -- Price --
                Padding(
                  padding: const EdgeInsets.only(left: TSizes.sm),
                  child: TProductPriceText(
                    price: displayPrice,
                    isLarge: true,
                  ),
                ),

                Obx(() {
                  final cartItem = controller.cartItems.firstWhere(
                        (item) => item.productId == product.id,
                    orElse: () => CartItemModel.empty(),
                  );
                  final quantityInCart = cartItem.quantity;

                  return GestureDetector(
                    onTap: () => controller.addOneItemToCart(product),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: TColors.dark,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(TSizes.cardRadiusMd),
                          bottomRight: Radius.circular(TSizes.productImageRadius),
                        ),
                      ),
                      child: SizedBox(
                        width: TSizes.iconLg * 1.2,
                        height: TSizes.iconLg * 1.2,
                        child: quantityInCart > 0
                            ? Center(
                          child: Text(
                            quantityInCart.toString(),
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge!
                                .apply(color: TColors.white),
                          ),
                        )
                            : const Center(
                          child: Icon(Iconsax.add, color: TColors.white),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            )
          ],
        ),
      ),
    );
  }
}