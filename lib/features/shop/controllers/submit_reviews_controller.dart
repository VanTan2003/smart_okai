import 'package:get/get.dart';
import 'package:project_okai/features/shop/models/cart_item_model.dart';
import 'package:project_okai/navigation_menu.dart';

class SubmitReviewScreenController extends GetxController {
  static SubmitReviewScreenController get instance => Get.find();

  final itemsToReview = <CartItemModel>[].obs;

  @override
  void onInit() {
    final arguments = Get.arguments as Map<String, dynamic>;
    final List<CartItemModel> items = arguments['itemsToReview'];
    itemsToReview.assignAll(items);
    super.onInit();
  }

  void onReviewSubmitted(CartItemModel reviewedItem) {
    itemsToReview.removeWhere((item) => item.productId == reviewedItem.productId);

    if (itemsToReview.isEmpty) {
      Future.delayed(const Duration(milliseconds: 800), () {
        Get.off(() => const NavigationMenu());
      });
    }
  }
}