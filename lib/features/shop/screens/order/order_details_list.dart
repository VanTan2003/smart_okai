import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/common/widgets/appbar/appbar.dart';
import 'package:project_okai/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:project_okai/features/shop/controllers/order_controller.dart';
import 'package:project_okai/features/shop/models/order_model.dart';
import 'package:project_okai/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:project_okai/features/shop/screens/order/widgets/order_address.dart';
import 'package:project_okai/features/shop/screens/order/widgets/order_billingdetails.dart';
import 'package:project_okai/features/shop/screens/order/widgets/order_payment.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/utils/constanst/enums.dart';
import 'package:project_okai/utils/constanst/sizes.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

import '../product_reviews/widgets/submit_reviews.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key, required this.order});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    final controller = OrderController.instance;
    final dark = THelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: TAppBar(showBackArrow: true, title: Text('tOrderDetails'.tr, style: Theme.of(context).textTheme.headlineSmall)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              TCartItems(
                items: order.items,
                displayMode: TCartItemDisplayMode.orderReview,
              ),
              const SizedBox(height: TSizes.spaceBtwSections),

              TRoundedContainer(
                showBorder: true,
                padding: const EdgeInsets.all(TSizes.md),
                backgroundColor: dark ? TColors.black : TColors.white,
                child: Column(
                  children: [
                    BillingDetails(order: order),

                    const Divider(),

                    const SizedBox(height: TSizes.spaceBtwItems),

                    PaymentDetails(paymentMethod: order.paymentMethod),

                    const SizedBox(height: TSizes.spaceBtwItems),

                    ShippingAddressDetails(order: order),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Obx(
            () {
          final index = controller.userOrders.indexWhere((o) => o.documentId == order.documentId);

          if (index != -1) {
            final reactiveOrder = controller.userOrders[index];
            final itemsToReview = reactiveOrder.items.where((e) => e.isReviewed != true).toList();

            return Padding(
              padding: const EdgeInsets.all(TSizes.defaultSpace),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (reactiveOrder.status == OrderStatus.pending || reactiveOrder.status == OrderStatus.awaitingPickup)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => controller.cancelOrder(reactiveOrder),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                        child: Text('tCancelOrder'.tr),
                      ),
                    ),

                  if (reactiveOrder.status == OrderStatus.delivered && itemsToReview.isNotEmpty)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.to(
                                () => const SubmitReviewScreen(),
                            arguments: {
                              "orderId": reactiveOrder.documentId,
                              "orderItems": reactiveOrder.items,
                              "itemsToReview": itemsToReview,
                            },
                          );
                        },
                        child: Text('tReview'.tr),
                      ),
                    ),
                ],
              ),
            );
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}



