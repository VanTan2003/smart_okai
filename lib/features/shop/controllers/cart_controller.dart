import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/shop/models/cart_item_model.dart';
import 'package:project_okai/features/shop/models/product_model.dart';
import 'package:project_okai/utils/popups/loader.dart';
import '../../../common/widgets/loaders/circular_loader.dart';
import '../../../data/repositories/cart/cart_repository.dart';
import '../../../data/repositories/products/product_repository.dart';
import '../../../utils/constanst/sizes.dart';
import '../screens/check_out/check_out.dart';

class CartController extends GetxController {
  static CartController get instance => Get.find();

  final isEditMode = false.obs;

  final _cartRepository = Get.put(CartRepository());

  final _productRepository = ProductRepository.instance;
  /// Variables
  RxList<CartItemModel> cartItems = <CartItemModel>[].obs;

  RxInt productQuantityInCart = 1.obs;

  final isLoading = false.obs;

  void toggleEditMode() {
    isEditMode.value = !isEditMode.value;
  }

  void selectAllItems(bool? value) {
    for (var item in cartItems) {
      item.isSelected = value ?? false;
    }
    cartItems.refresh();
  }

  /// Getters for automatic calculation
  double get totalCartPrice => cartItems.fold(0.0, (sum, item) => sum + (item.price * item.quantity));

  int get noOfCartItems => cartItems.fold(0, (sum, item) => sum + item.quantity);

  int get uniqueCartItems => cartItems.length;

  double get selectedCartPrice => cartItems
      .where((item) => item.isSelected)
      .fold(0.0, (sum, item) => sum + (item.price * item.quantity));

  int get selectedCartItemsCount => cartItems
      .where((item) => item.isSelected)
      .fold(0, (sum, item) => sum + item.quantity);

  List<CartItemModel> get selectedCartItems => cartItems.where((item) => item.isSelected).toList();

  void toggleItemSelected(CartItemModel item) {
    final index = cartItems.indexWhere((i) => i.productId == item.productId);
    if (index != -1) {
      cartItems[index].isSelected = !cartItems[index].isSelected;
      cartItems.refresh();
    }
  }
  @override
  void onInit() {
    super.onInit();
    loadUserCart();
  }
  void deleteSelectedItems() {
    if (selectedCartItems.isEmpty) {
      TLoaders.warningSnackBar(title: 'tNoProductSelectedTitle'.tr, message: 'tPleaseSelectProductToDelete'.tr);
      return;
    }
    final screenWidth = Get.width;

    final double dialogWidth = screenWidth * 0.85;
    final double buttonHeight = dialogWidth * 0.155;
    final double buttonWidth = dialogWidth * 0.3;
    final double titleFontSize = screenWidth * 0.055;
    final double contentFontSize = screenWidth * 0.035;
    final double buttonFontSize = screenWidth * 0.03;

    Get.dialog(
      AlertDialog(
        content: SizedBox(
          width: dialogWidth,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'tRemoveProductTitle'.tr,
                style: TextStyle(fontSize: titleFontSize, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              Text(
                'tRemoveProductMessage'.tr,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: contentFontSize),
              ),
            ],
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
                  child: Text(
                    'tCancel'.tr,
                    style: TextStyle(fontSize: buttonFontSize),
                  ),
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
                      cartItems.removeWhere((item) => item.isSelected);

                      if (Get.isDialogOpen!) Get.back();

                      if (cartItems.isEmpty) isEditMode.value = false;

                      TLoaders.customToast(message: 'tProductRemovedMessage'.tr);
                    } catch (e) {
                      if (Get.isDialogOpen!) Get.back();
                      TLoaders.errorSnackBar(title: 'Notification11'.tr, message: e.toString());
                    }
                  },
                  child: Text(
                    'Confirm'.tr,
                    style: TextStyle(fontSize: buttonFontSize),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  bool _isShowingWarning = false;

  void updateCartItemQuantity(CartItemModel item, int newQuantity) async {
    if (newQuantity < 1) {
      removeOneFromCartItem(item);
      return;
    }

    try {
      final product = await _productRepository.getSingleProduct(item.productId);

      int finalQuantity = newQuantity;

      if (newQuantity > product.stock) {
        if (!_isShowingWarning) {
          _isShowingWarning = true;
          TLoaders.warningSnackBar(
            title: 'tAttention'.tr,
            message: 'tMaxQuantityReached'.tr,
          );
          Future.delayed(const Duration(seconds: 1), () {
            _isShowingWarning = false;
          });
        }
        finalQuantity = product.stock;
      }

      int index = cartItems.indexWhere((cartItem) => cartItem.productId == item.productId);
      if (index != -1) {
        cartItems[index].quantity = finalQuantity;
        await _cartRepository.updateItemQuantity(item.productId, finalQuantity);
        cartItems.refresh();
      }
    } catch (e) {
      TLoaders.errorSnackBar(
        title: 'Notification11'.tr,
        message: 'tErrorCheckingStock'.tr,
      );
    }
  }


  Future<void> loadUserCart() async {
    try {
      isLoading.value = true;
      final userCart = await _cartRepository.fetchUserCart();
      cartItems.assignAll(userCart);
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Notification11'.tr,message: e.toString());
    }finally{
      isLoading.value = false;
    }
  }

  void addToCart(ProductModel product) {
    if (productQuantityInCart.value < 1) {
      TLoaders.customToast(message: 'tPleaseSelectQuantity'.tr);
      return;
    }
    if (product.stock < productQuantityInCart.value) {
      TLoaders.warningSnackBar(title: 'Notification11'.tr, message: 'tQuantityExceedsStock'.tr);
      return;
    }

    final index = cartItems.indexWhere((item) => item.productId == product.id);

    if (index >= 0) {
      cartItems[index].quantity += productQuantityInCart.value;
      cartItems.refresh();
      _cartRepository.updateItemQuantity(product.id, cartItems[index].quantity);
    } else {
      final newCartItem = convertToCartItem(product, productQuantityInCart.value);
      cartItems.add(newCartItem);
      _cartRepository.addOrUpdateCartItem(newCartItem);
    }

    TLoaders.customToast(message: 'tProductAddedMessage'.tr);
    productQuantityInCart.value = 1;
  }


  void addOneItemToCart(ProductModel product) {
    if (product.stock < 1) {
      TLoaders.warningSnackBar(title: 'Notification11'.tr, message: 'tProductOutOfStock'.tr);
      return;
    }

    final index = cartItems.indexWhere((item) => item.productId == product.id);

    if (index >= 0) {
      if (cartItems[index].quantity < product.stock) {
        cartItems[index].quantity += 1;
        _cartRepository.updateItemQuantity(product.id, cartItems[index].quantity);
        cartItems.refresh();
        TLoaders.customToast(message: 'tProductAddedMessage'.tr);
      } else {
        TLoaders.warningSnackBar(
          title: 'tAttention'.tr,
          message: 'tMaxQuantityReached'.tr,
        );
      }
    } else {
      final newCartItem = convertToCartItem(product, 1);
      cartItems.add(newCartItem);
      _cartRepository.addOrUpdateCartItem(newCartItem);
      TLoaders.customToast(message: 'tProductAddedMessage'.tr);
    }
  }
  void addOneToCartItem(CartItemModel item) async {
    int index = cartItems.indexWhere((cartItem) => cartItem.productId == item.productId);
    if (index >= 0) {
      try {
        final product = await _productRepository.getSingleProduct(item.productId);

        if (cartItems[index].quantity < product.stock) {
          cartItems[index].quantity += 1;
          _cartRepository.updateItemQuantity(item.productId, cartItems[index].quantity);
          cartItems.refresh();
        } else {
          TLoaders.warningSnackBar(
            title: 'tAttention'.tr,
            message: 'tMaxQuantityReached'.tr,
          );
        }
      } catch (e) {
        TLoaders.errorSnackBar(title: 'Notification11'.tr, message: 'tErrorCheckingStock'.tr);
      }
    }
  }
  void removeOneFromCartItem(CartItemModel item) {
    int index = cartItems.indexWhere((cartItem) => cartItem.productId == item.productId);

    if (index >= 0) {
      if (cartItems[index].quantity > 1) {
        cartItems[index].quantity -= 1;
        _cartRepository.updateItemQuantity(item.productId, cartItems[index].quantity);
        cartItems.refresh();
      } else {
        final screenWidth = Get.width;
        final double dialogWidth = screenWidth * 0.85;
        final double buttonHeight = dialogWidth * 0.155;
        final double buttonWidth = dialogWidth * 0.3;
        final double titleFontSize = screenWidth * 0.055;
        final double contentFontSize = screenWidth * 0.035;
        final double buttonFontSize = screenWidth * 0.03;

        Get.dialog(
          AlertDialog(
            content: SizedBox(
              width: dialogWidth,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'tRemoveProductTitle'.tr,
                    style: TextStyle(fontSize: titleFontSize, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  Text(
                    'tRemoveProductMessage'.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: contentFontSize),
                  ),
                ],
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
                      child: Text(
                        'tCancel'.tr,
                        style: TextStyle(fontSize: buttonFontSize),
                      ),
                    ),
                  ),
                  SizedBox(width: TSizes.spaceBtwItems / 2),
                  SizedBox(
                    height: buttonHeight,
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
                          await _cartRepository.removeCartItem(item.productId);
                          cartItems.removeAt(index);
                          cartItems.refresh();

                          if (Get.isDialogOpen!) Get.back();

                          TLoaders.customToast(message: 'tProductRemovedMessage'.tr);
                        } catch (e) {
                          if (Get.isDialogOpen!) Get.back();
                          TLoaders.errorSnackBar(title: 'Notification11'.tr, message: e.toString());
                        }
                      },
                      child: Text(
                        'Confirm'.tr,
                        style: TextStyle(fontSize: buttonFontSize),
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
  }

  void checkout() {
    if (selectedCartPrice <= 0) {
      TLoaders.warningSnackBar(
        title: 'tNoItemSelectedTitle'.tr,
        message: 'tNoItemSelectedMessage'.tr,
      );
    } else {
      Get.to(() => const CheckoutScreen());
    }
  }
  Future<void> clearCart() async {
    try {
      final selectedItems = cartItems.where((item) => item.isSelected).toList();
      if (selectedItems.isEmpty) return;

      for (final item in selectedItems) {
        await _cartRepository.removeCartItem(item.productId);
      }

      cartItems.removeWhere((item) => item.isSelected);
      cartItems.refresh();

    } catch (e) {
      TLoaders.warningSnackBar(title: 'tErrorTitle'.tr, message: 'tErrorClearingCart'.tr);
    }
  }

  CartItemModel convertToCartItem(ProductModel product, int quantity) {
    final discountPercentage = product.sale;
    final displayPrice = discountPercentage > 0
        ? product.price * (1 - discountPercentage / 100)
        : product.price.toDouble();
    final imageUrl = product.images.isNotEmpty ? product.images[0] : '';

    final newCartItem = CartItemModel(
      productId: product.id,
      name: product.name,
      price: displayPrice,
      quantity: quantity,
      image: imageUrl,
    );

    return newCartItem;
  }
}