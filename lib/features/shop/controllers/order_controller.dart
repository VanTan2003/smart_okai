import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/data/repositories/authentication/authentication_repostitory.dart';
import 'package:project_okai/data/repositories/products/product_repository.dart';
import 'package:project_okai/navigation_menu.dart';
import 'package:project_okai/utils/constanst/enums.dart';

import '../../../common/widgets/loaders/circular_loader.dart';
import '../../../common/widgets/success_screen/success_screen.dart';
import '../../../data/repositories/order/order_repository.dart';
import '../../../utils/constanst/image_strings.dart';
import '../../../utils/constanst/sizes.dart';
import '../../../utils/popups/full_screen_loader.dart';
import '../../../utils/popups/loader.dart';
import '../../personalization/controllers/address_controller.dart';
import '../models/order_model.dart';
import 'cart_controller.dart';
import 'checkout_controller.dart';

class OrderController extends GetxController {
  static OrderController get instance => Get.find();

  // Variables
  final cartController = CartController.instance;
  final addressController = AddressController.instance;
  final checkoutController = CheckoutController.instance;
  final productRepository=ProductRepository.instance;
  final orderRepository = Get.put(OrderRepository());
  final userOrders = <OrderModel>[].obs;
  final filteredOrders = <OrderModel>[].obs;
  final selectedStatus = Rx<OrderStatus?>(null);
  @override
  void onInit() {
    super.onInit();
    fetchUserOrders();
  }
  Future<void> fetchUserOrders() async {
    try {
      final fetchedOrders = await orderRepository.fetchUserOrders();
      fetchedOrders.sort((a, b) => b.orderDate.compareTo(a.orderDate));
      userOrders.assignAll(fetchedOrders);
      filterOrdersByStatus(selectedStatus.value);
    } catch (e) {
      TLoaders.warningSnackBar(
          title: 'Notification11'.tr, message: e.toString());
    }
  }

  Map<String, int> getOrderStats() {
    int pendingCount = userOrders
        .where((order) => order.status == OrderStatus.pending)
        .length;

    int shippingCount = userOrders
        .where((order) =>
    order.status == OrderStatus.shipping ||
        order.status == OrderStatus.delivering)
        .length;

    int completedCount = userOrders
        .where((order) => order.status == OrderStatus.delivered)
        .length;

    return {
      'pending': pendingCount,
      'shipping': shippingCount,
      'completed': completedCount,
    };
  }


  void filterOrdersByStatus(OrderStatus? status) {
    selectedStatus.value = status;
    if (status == null) {
      filteredOrders.assignAll(userOrders);
    } else {
      final results = userOrders.where((order) => order.status == status).toList();
      filteredOrders.assignAll(results);
    }
  }

  // Add methods for order processing
  void processOrder(double totalAmount) async {
    try{
      TFullScreenLoader.openLoadingDialog('tProcessingYourOrder'.tr, TImages.pencilAnimation);

      final userId=AuthenticationRepository.instance.authUser.uid;
      if(userId.isEmpty) return;

      final paymentType = checkoutController.selectedPaymentType.value;
      final paymentMethodName = paymentType == PaymentType.card
          ? checkoutController.selectedPaymentMethod.value.name
          : 'tCashOnDelivery'.tr;
      final order= OrderModel(
          id: UniqueKey().toString(),
          userId: userId,
          status: OrderStatus.pending,
          totalAmount: totalAmount,
          orderDate: DateTime.now(),
          paymentMethod: paymentMethodName,
          address: addressController.selectedAddress.value,
          deliveryDate:  DateTime.now().add(const Duration(days: 5)),
          items: cartController.selectedCartItems,
      );

      await orderRepository.saveOrder(order, userId);

      for (var item in order.items) {
        await productRepository.updateProductStock(item.productId, item.quantity);
      }

      cartController.clearCart();
      Get.off(() => SuccessScreen(
        image: TImages.pencilAnimation,
        Title: 'tPaymentSuccessTitle'.tr,
        subTitle: 'tPaymentSuccessSubTitle'.tr,
        onPressed: () => Get.off(() => const NavigationMenu()),
      ));

    }catch(e){
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'Notification11'.tr, message: e.toString());
    }
  }
  void cancelOrder(OrderModel order) async {
    final screenWidth = Get.width;
    final double dialogWidth = screenWidth * 0.85;
    final double buttonHeight = dialogWidth * 0.155;
    final double buttonWidth = dialogWidth * 0.3;
    final double titleFontSize = screenWidth * 0.055;
    final double contentFontSize = screenWidth * 0.035;
    final double buttonFontSize = screenWidth * 0.03;

    Get.dialog(
      AlertDialog(
        title: Text(
          'tCancelOrderConfirmationTitle'.tr,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: titleFontSize, fontWeight: FontWeight.bold),
        ),
        content: SizedBox(
          height: buttonHeight,
          width: dialogWidth,
          child: Text(
            'tCancelOrderConfirmationMessage'.tr,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: contentFontSize),
          ),
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: buttonHeight,
                width: buttonWidth,
                child: OutlinedButton(
                  onPressed: () => Get.back(),
                  child: Text('tCancel'.tr, style: TextStyle(fontSize: buttonFontSize)),
                ),
              ),
              SizedBox(width: TSizes.spaceBtwItems / 2),
              SizedBox(
                width: buttonWidth,
                child: ElevatedButton(
                  onPressed: () async {
                    Get.back();

                    Get.defaultDialog(
                      title: '',
                      barrierDismissible: false,
                      backgroundColor: Colors.transparent,
                      content: const TCircularLoader(),
                    );

                    try {
                      if (order.documentId == null || order.documentId!.isEmpty) {
                        throw 'tOrderNotFoundToCancel'.tr;
                      }

                      await orderRepository.updateOrderField(
                          order.documentId!,
                          {'status': OrderStatus.cancelled.toString()}
                      );

                      for (var item in order.items) {
                        await productRepository.updateProductStock(item.productId, -item.quantity);
                      }

                      final index = userOrders.indexWhere((o) => o.documentId == order.documentId);
                      if (index != -1) {
                        final updatedOrder = OrderModel(
                          documentId: order.documentId,
                          id: order.id,
                          userId: order.userId,
                          status: OrderStatus.cancelled,
                          items: order.items,
                          totalAmount: order.totalAmount,
                          orderDate: order.orderDate,
                          paymentMethod: order.paymentMethod,
                          address: order.address,
                          deliveryDate: order.deliveryDate,
                        );
                        userOrders[index] = updatedOrder;
                        userOrders.refresh();
                      }

                      if (Get.isDialogOpen!) Get.back();
                      TLoaders.successSnackBar(title: 'tSuccess'.tr, message: 'tOrderCancelledMessage'.tr);

                      Get.off(() => NavigationMenu());

                    } catch (e) {
                      if (Get.isDialogOpen!) Get.back();
                      TLoaders.errorSnackBar(title: 'tErrorOccurred'.tr, message: e.toString());
                    }
                  },
                  child: Text('Confirm'.tr, style: TextStyle(fontSize: buttonFontSize)),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}