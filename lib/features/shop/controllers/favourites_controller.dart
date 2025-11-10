import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/shop/models/product_model.dart';

import '../../../data/repositories/products/product_repository.dart';
import '../../../utils/popups/loader.dart';

class FavouritesController extends GetxController {
  static FavouritesController get instance => Get.find();

  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;
  final productRepository = Get.put(ProductRepository());

  final isLoading = false.obs;
  final RxList<String> favourites = <String>[].obs;
  final RxList<ProductModel> favoriteProducts = <ProductModel>[].obs;

  @override
  void onInit() {
    fetchUserFavoriteProducts();
    super.onInit();
  }

  Future<void> fetchUserFavoriteProducts() async {
    try {
      isLoading.value = true;
      final uid = _auth.currentUser?.uid;
      if (uid == null) return;

      final userDoc = await _db.collection("Users").doc(uid).get();

      if (userDoc.exists && userDoc.data()!.containsKey('favourites')) {
        final favouriteIds = List<String>.from(userDoc.data()!['favourites'] as List);
        favourites.assignAll(favouriteIds);

        if (favourites.isNotEmpty) {
          final products = await productRepository.getFavouritesProducts(favourites);
          favoriteProducts.assignAll(products);
        } else {
          favoriteProducts.clear();
        }
      } else {
        favourites.clear();
        favoriteProducts.clear();
      }
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Lỗi', message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleFavourite(String productId) async {
    final uid = _auth.currentUser?.uid;
    try {
      final userRef = _db.collection("Users").doc(uid);
      final isCurrentlyFavourite = isFavourite(productId);

      if (isCurrentlyFavourite) {
        await userRef.update({ "favourites": FieldValue.arrayRemove([productId]) });
        favourites.remove(productId);
        favoriteProducts.removeWhere((product) => product.id == productId);
        TLoaders.customToast(message: 'tWhishListRemove'.tr);
      } else {
        await userRef.update({ "favourites": FieldValue.arrayUnion([productId]) });
        favourites.add(productId);

        final product = await productRepository.getSingleProduct(productId);
        favoriteProducts.add(product);
        TLoaders.customToast(message: 'tWhishListAdd'.tr);
      }
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Notification11'.tr, message: e.toString());
    }
  }
  bool isFavourite(String productId) {
    return favourites.contains(productId);
  }
}