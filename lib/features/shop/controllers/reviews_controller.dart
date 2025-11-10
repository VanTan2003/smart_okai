import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:project_okai/features/personalization/controllers/user_controller.dart';
import 'package:project_okai/utils/popups/loader.dart';
import 'package:project_okai/utils/popups/full_screen_loader.dart';
import 'package:project_okai/utils/constanst/image_strings.dart';
import 'package:google_mlkit_language_id/google_mlkit_language_id.dart';
import 'package:http/http.dart' as http;

import '../../../data/repositories/reviews/reviews_repository.dart';
import '../../../data/repositories/user/user_repositories.dart';
import '../models/cart_item_model.dart';
import '../models/order_model.dart';

class ProductReviewController extends GetxController {
  static ProductReviewController get instance => Get.find();

  final repository = Get.put(ProductReviewRepository());
  final userRepository = Get.put(UserRepository());
  final userController = UserController.instance;

  final isLoading = false.obs;
  final rating = 0.0.obs;
  final reviewComment = TextEditingController();
  final images = <XFile>[].obs;
  RxList<String> videos = <String>[].obs;
  final _db = FirebaseFirestore.instance;
  final languageIdentifier = LanguageIdentifier(confidenceThreshold: 0.5);

  @override
  void onClose() {
    languageIdentifier.close();
    super.onClose();
  }

  void setRating(double newRating) {
    rating.value = newRating;
  }

  Future<void> pickImages() async {
    final pickedFiles = await ImagePicker().pickMultiImage(imageQuality: 80);
    if (pickedFiles.isNotEmpty) {
      images.addAll(pickedFiles);
    }
  }

  Future<void> pickVideo() async {
    final XFile? picked =
    await ImagePicker().pickVideo(source: ImageSource.gallery);
    if (picked != null) {
      final url = await userRepository.uploadVideo(picked);
      videos.add(url);
    }
  }

  void removeImage(int index) {
    images.removeAt(index);
  }

  void removeVideo(int index) {
    videos.removeAt(index);
  }

  Future<void> pickMedia(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text("Chọn ảnh"),
                onTap: () async {
                  Navigator.pop(ctx);
                  await pickImages();
                },
              ),
              ListTile(
                leading: const Icon(Icons.video_library),
                title: const Text("Chọn video"),
                onTap: () async {
                  Navigator.pop(ctx);
                  await pickVideo();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // --- Translate helper ---
  Future<String?> translateText(
      String text, String sourceLang, String targetLang) async {
    try {
      final response = await http.post(
        Uri.parse("https://translate.argosopentech.com/translate"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "q": text,
          "source": sourceLang,
          "target": targetLang,
          "format": "text"
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["translatedText"];
      } else {
        print("Lỗi dịch: ${response.body}");
        return null;
      }
    } catch (e) {
      print("Exception khi dịch: $e");
      return null;
    }
  }

  Future<void> submitReview(
      String productId,
      String orderId, {
        required CartItemModel item,
        required Function(CartItemModel) onSuccess,
      }) async {
    try {
      isLoading.value = true;
      TFullScreenLoader.openLoadingDialog(
        'tSubmittingReview'.tr,
        TImages.docerAnimation,
      );

      if (rating.value == 0) {
        TFullScreenLoader.stopLoading();
        TLoaders.warningSnackBar(
          title: 'tIncompleteTitle'.tr,
          message: 'tPleaseSelectRating'.tr,
        );
        return;
      }

      // Xử lý comment + dịch
      final originalComment = reviewComment.text.trim();
      final Map<String, String> comments = {};
      String originalLangCode = 'none';

      if (originalComment.isNotEmpty) {
        final detectedLangBCP47 =
        await languageIdentifier.identifyLanguage(originalComment);
        final detectedLang = detectedLangBCP47.split('-').first;
        originalLangCode =
        (detectedLang == 'vi' || detectedLang == 'en') ? detectedLang : 'en';

        String targetLang = originalLangCode == 'vi' ? 'en' : 'vi';
        String? translatedComment = await translateText(
          originalComment,
          originalLangCode,
          targetLang,
        );

        comments[originalLangCode] = originalComment;
        if (translatedComment != null && translatedComment.isNotEmpty) {
          comments[targetLang] = translatedComment;
        }
      }

      final imageUrls = <String>[];
      try {
        if (images.isNotEmpty) {
          for (final img in images) {
            final url = await userRepository.uploadImage(img.path, img);
            imageUrls.add(url);
          }
        }
      } catch (e) {
        print("Upload ảnh lỗi: $e");
      }

      final videoUrls = List<String>.from(videos);

      final Map<String, dynamic> reviewData = {
        'OrderId': orderId,
        'UserId': userController.user.value.id,
        'UserName': userController.user.value.userName,
        'UserProfileImage': userController.user.value.profilePicture,
        'ProductId': productId,
        'Rating': rating.value,
        'Images': imageUrls,
        'VideoUrls': videoUrls,
        'Timestamp': FieldValue.serverTimestamp(),
        'comment_original_lang': originalLangCode,
        'Comment': comments,
      };

      await repository.submitReviewAndUpdateProduct(reviewData, productId);

      final userId = userController.user.value.id;
      if (userId.isEmpty) {
        throw 'User information not found. Please try logging in again.'.tr;
      }

      final orderRef =
      _db.collection('Users').doc(userId).collection('Orders').doc(orderId);
      final orderSnapshot = await orderRef.get();
      if (!orderSnapshot.exists) throw 'Order not found.'.tr;

      final orderData = OrderModel.fromSnapshot(orderSnapshot);
      final currentItems = orderData.items;

      final updatedItems = currentItems.map((e) {
        return {
          ...e.toJson(),
          "isReviewed": e.productId == productId ? true : e.isReviewed
        };
      }).toList();

      await orderRef.update({"items": updatedItems});

      TFullScreenLoader.stopLoading();
      TLoaders.customToast(message: 'tThankYouForReview'.tr);

      resetForm();
      onSuccess(item);
    } catch (e) {
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(
        title: 'tErrorBang'.tr,
        message: e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  void resetForm() {
    rating.value = 0.0;
    reviewComment.clear();
    images.clear();
    videos.clear();
  }
}
