import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/shop/screens/product_details/product_details.dart';
import 'package:project_okai/navigation_menu.dart';

import '../../../../../common/widgets/loaders/animation_loaders.dart';
import '../../../../../data/repositories/products/product_repository.dart';
import '../../../../../utils/constanst/colors.dart';
import '../../../../../utils/constanst/image_strings.dart';
import '../../../../../utils/constanst/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../../../../utils/popups/loader.dart';
import '../../../controllers/cart_controller.dart';
import '../../../models/cart_item_model.dart';

import 'cart_checkbox.dart';
import 'cart_item.dart';

enum TCartItemDisplayMode {
  cart,
  orderReview,
}

class TCartItems extends StatelessWidget {
  const TCartItems({
    super.key,
    required this.items,
    this.showCheckbox = true,
    this.showButtonAddAndRemove = true,
    this.displayMode = TCartItemDisplayMode.cart,
  });

  final List<CartItemModel> items;
  final bool showCheckbox, showButtonAddAndRemove;
  final TCartItemDisplayMode displayMode;

  void _navigateToProductDetail(String productId) async {
    try {
      final productRepository = ProductRepository.instance;
      final product = await productRepository.getSingleProduct(productId);

      Get.to(() => ProductDetail(product: product));

    } catch (e) {
      TLoaders.errorSnackBar(title: 'Notification11'.tr, message: e.toString());
    }
  }


  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    final isDark = THelperFunctions.isDarkMode(context);

    if (items.isEmpty) {
      return TAnimationLoaderWidget(
        text: 'tWhoopsCartEmpty'.tr,
        animation: TImages.pencilAnimation,
        showAction: true,
        actionText: 'tLetsFillIt'.tr,
        onActionPressed: () => Get.offAll(() => const NavigationMenu()),
      );
    }

    final screenWidth = MediaQuery.of(context).size.width;

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: TSizes.spaceBtwItems),
      itemBuilder: (_, index) {
        final item = items[index];

        /// ================= Order Review Mode =================
        if (displayMode == TCartItemDisplayMode.orderReview) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: TSizes.sm),
            child: GestureDetector(
              onTap: () => _navigateToProductDetail(item.productId),
              child: Container(
                padding: const EdgeInsets.all(TSizes.sm),
                decoration: BoxDecoration(
                  border: Border.all(
                    color:  isDark ? TColors.darkerGrey : TColors.grey,
                  ),
                  borderRadius: BorderRadius.circular(TSizes.cardRadiusLg),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    /// Product Image
                    Container(
                      width: screenWidth * 0.15,
                      height: screenWidth * 0.15,
                      decoration: BoxDecoration(
                        color: isDark ? TColors.darkerGrey : TColors.grey,
                        borderRadius: BorderRadius.circular(TSizes.cardRadiusSm),
                        image: DecorationImage(
                          image: NetworkImage(item.image!),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: TSizes.spaceBtwItems),

                    /// Product Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.getLocalizedName(),
                            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                              fontSize: screenWidth < 360 ? 12 : 14,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: TSizes.spaceBtwSections - 10),

                          Row(
                            children: [
                              Text(
                                'tQuantity'
                                    .trParams({'quantity': item.quantity.toString()}),
                                style: Theme.of(context).textTheme.labelSmall,
                              ),

                              const Spacer(),

                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  THelperFunctions.formatCurrency(
                                      item.price),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(color: TColors.error),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        /// ================= Cart Mode =================
        else {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: TSizes.sm),
            child: Container(
              padding: const EdgeInsets.all(TSizes.sm),
              decoration: BoxDecoration(
                border: Border.all(
                  color: isDark ? TColors.darkerGrey : TColors.grey,
                ),
                borderRadius: BorderRadius.circular(TSizes.cardRadiusLg),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (showCheckbox)
                    Padding(
                      padding: const EdgeInsets.only(right: 6, left: 0),
                      child: TCartCheckBox(
                        value: item.isSelected,
                        onChanged: (value) =>
                            cartController.toggleItemSelected(item),
                      ),
                    ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _navigateToProductDetail(item.productId),
                      child: TCartItem(
                        item: item,
                        showButtonAddAndRemove: showButtonAddAndRemove,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      },
    );
  }
}