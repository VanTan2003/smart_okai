import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/shop/models/cart_item_model.dart';
import 'package:project_okai/data/repositories/authentication/authentication_repostitory.dart';

class CartRepository extends GetxController {
  static CartRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String get currentUserId {
    return AuthenticationRepository.instance.authUser.uid;
  }


  Future<List<CartItemModel>> fetchUserCart() async {
    try {
      if (currentUserId.isEmpty) throw 'tUserInfoNotFoundRelogin'.tr;

      final snapshot = await _db.collection('Users').doc(currentUserId).collection('Cart').get();
      return snapshot.docs.map((doc) => CartItemModel.fromJson(doc.data())).toList();
    } catch (e) {
      throw 'tErrorFetchingCart'.tr;
    }
  }

  Future<void> addOrUpdateCartItem(CartItemModel cartItem) async {
    try {
      if (currentUserId.isEmpty) throw 'tUserInfoNotFound'.tr;

      await _db.collection('Users').doc(currentUserId).collection('Cart').doc(cartItem.productId).set(cartItem.toJson());
    } catch (e) {
      throw 'tErrorAddingToCart'.tr;
    }
  }

  Future<void> updateItemQuantity(String productId, int quantity) async {
    try {
      if (currentUserId.isEmpty) throw 'tUserInfoNotFound'.tr;

      await _db.collection('Users').doc(currentUserId).collection('Cart').doc(productId).update({'quantity': quantity});
    } catch (e) {
      throw 'tErrorUpdatingCart'.tr;
    }
  }

  Future<void> removeCartItem(String productId) async {
    try {
      if (currentUserId.isEmpty) throw 'tUserInfoNotFound'.tr;;

      await _db.collection('Users').doc(currentUserId).collection('Cart').doc(productId).delete();
    } catch (e) {
      throw 'tErrorRemovingFromCart'.tr;
    }
  }
}