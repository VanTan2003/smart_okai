import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/common/widgets/appbar/appbar.dart';
import 'package:project_okai/features/shop/controllers/cart_controller.dart';
import 'package:project_okai/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/utils/constanst/sizes.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    return Scaffold(
      appBar: TAppBar(
        showBackArrow: true,
        title: Text('tCart'.tr, style: Theme.of(context).textTheme.headlineSmall),
        acctions: [
          Obx(
                () => controller.cartItems.isEmpty
                ? const SizedBox()
                : TextButton(
              onPressed: () => controller.toggleEditMode(),
              child: Text(
                controller.isEditMode.value ? 'tDone'.tr : 'tEdit'.tr,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ),
        ],
      ),
      body: Obx(
            () => TCartItems(items: controller.cartItems.toList()),
      ),
      bottomNavigationBar: Obx(
            () {
          if (controller.cartItems.isEmpty) return const SizedBox();

          return controller.isEditMode.value
              ? const _EditModeBottomBar()
              : const _CheckoutModeBottomBar();
        },
      ),
    );
  }
}

class _CheckoutModeBottomBar extends StatelessWidget {
  const _CheckoutModeBottomBar();

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: TSizes.defaultSpace, vertical: TSizes.sm),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), spreadRadius: 1, blurRadius: 5)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Obx(() {
                final isAllSelected = controller.cartItems.isNotEmpty && controller.cartItems.every((item) => item.isSelected);
                return Checkbox(
                  value: isAllSelected,
                  onChanged: (value) => controller.selectAllItems(value),
                );
              }),
              Text('tAll'.tr,style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold,),),
            ],
          ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Obx(
                      () => Text(
                    THelperFunctions.formatCurrency(controller.selectedCartPrice),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold,color: TColors.error),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: screenWidth * 0.35,
            child: ElevatedButton(
              onPressed: () => controller.checkout(),
              child: Obx(
                    () => Text('tPurchase'.trParams({'count': controller.selectedCartItems.length.toString()})),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EditModeBottomBar extends StatelessWidget {
  const _EditModeBottomBar();

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: TSizes.defaultSpace, vertical: TSizes.sm),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), spreadRadius: 1, blurRadius: 5)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Obx(() {
                final isAllSelected = controller.cartItems.isNotEmpty && controller.cartItems.every((item) => item.isSelected);
                return Checkbox(
                  value: isAllSelected,
                  onChanged: (value) => controller.selectAllItems(value),
                );
              }),
              Text('tAll'.tr,style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold,),),
            ],
          ),
          Row(
            children: [
              SizedBox(
                width: screenWidth * 0.35,
                child: ElevatedButton(
                  onPressed: () => controller.deleteSelectedItems(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    elevation: 0,
                  ),
                  child: Text('tDelete'.tr),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}