import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/features/shop/controllers/cart_controller.dart';
import '../../../../features/shop/screens/cart/cart.dart';
import '../../../../utils/constanst/colors.dart';
import '../../../../utils/constanst/responsive_size.dart'; // Import TResponsiveSize

class TCartCountericon extends StatelessWidget {
  const TCartCountericon({
    super.key,
    required this.onPressed,
    required this.iconColor,
  });

  final VoidCallback onPressed;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);

    final controller = CartController.instance;

    return Obx(() {
      final count = controller.uniqueCartItems;

      return Stack(
        children: [
          IconButton(
            onPressed: () => Get.to(() => const CartScreen()),
            icon: Icon(
              Iconsax.shopping_bag,
              color: iconColor,
              size: TResponsiveSize.getSpacing(24),
            ),
            iconSize: TResponsiveSize.getSpacing(24), // Responsive button size
          ),
          Positioned(
            right: TResponsiveSize.getSpacing(0), // Responsive positioning
            top: TResponsiveSize.getSpacing(0), // Responsive positioning
            child: Container(
              width: TResponsiveSize.getSpacing(18), // Responsive width
              height: TResponsiveSize.getSpacing(18), // Responsive height
              decoration: BoxDecoration(
                color: TColors.black,
                borderRadius: BorderRadius.circular(
                  TResponsiveSize.getSpacing(100), // Responsive border radius
                ),
              ),
              child: Center(
                child: Text(
                  count.toString(),
                  style: Theme.of(context).textTheme.labelLarge!.apply(
                    color: TColors.white,
                  ).copyWith(
                    fontSize: TResponsiveSize.getFontSize(10), // Responsive font size
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}