import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:project_okai/utils/exceptions/firebase_exceptions.dart';
import 'package:project_okai/utils/exceptions/platform_exceptions.dart';

import '../../../features/shop/models/review_model.dart';

class ProductReviewRepository extends GetxController {
  static ProductReviewRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  Future<List<ProductReviewModel>> getReviewsForProduct(String productId) async {
    try {
      final snapshot = await _db.collection('Products').doc(productId).collection('Reviews').get();
      return snapshot.docs.map((doc) => ProductReviewModel.fromSnapshot(doc)).toList();
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Đã xảy ra lỗi không mong muốn. Vui lòng thử lại.';
    }
  }

  Future<void> submitReviewAndUpdateProduct(Map<String, dynamic> reviewData, String productId) async {
    try {
      final productRef = _db.collection('Products').doc(productId);

      await _db.runTransaction((transaction) async {
        final productSnapshot = await transaction.get(productRef);
        if (!productSnapshot.exists) {
          throw 'Sản phẩm không còn tồn tại.';
        }
        final productData = productSnapshot.data()!;

        final newReviewRef = productRef.collection('Reviews').doc();
        transaction.set(newReviewRef, reviewData);

        final oldRatingSummary = productData['ratingSummary'] as Map<String, dynamic>;
        final oldTotalCount = oldRatingSummary['totalCount'] as int;
        final oldAverage = (oldRatingSummary['average'] as num).toDouble();
        final distribution = Map<String, int>.from(oldRatingSummary['distribution']);

        final newTotalCount = oldTotalCount + 1;
        final newRating = reviewData['Rating'] as double;
        final newAverage = ((oldAverage * oldTotalCount) + newRating) / newTotalCount;

        final ratingKey = newRating.toInt().toString();
        distribution[ratingKey] = (distribution[ratingKey] ?? 0) + 1;

        final newRatingSummary = {
          'average': newAverage,
          'totalCount': newTotalCount,
          'distribution': distribution,
        };

        transaction.update(productRef, {'ratingSummary': newRatingSummary});
      });
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Đã xảy ra lỗi khi cập nhật đánh giá: ${e.toString()}';
    }
  }
  /// Upload multiple images to Cloudinary
  Future<List<String>> uploadImages(List<XFile> images) async {
    try {
      final cloudinary = CloudinaryPublic('dbqwu41uc', 'levantan', cache: false);
      final List<String> imageUrls = [];

      for (var image in images) {
        CloudinaryResponse response = await cloudinary.uploadFile(
          CloudinaryFile.fromFile(image.path, resourceType: CloudinaryResourceType.Image),
        );
        imageUrls.add(response.secureUrl);
      }
      return imageUrls;
    } on CloudinaryException catch (e) {
      print('Cloudinary Exception: ${e.message}');
      throw 'tCloudinarysub'.tr;
    } catch (e) {
      throw 'tTextError'.tr;
    }
  }

  /// Upload a single video to Cloudinary
  Future<String> uploadVideo(XFile video) async {
    try {
      final cloudinary = CloudinaryPublic('dbqwu41uc', 'levantan', cache: false);
      CloudinaryResponse response = await cloudinary.uploadFile(
        CloudinaryFile.fromFile(video.path, resourceType: CloudinaryResourceType.Video),
      );
      return response.secureUrl;
    } on CloudinaryException catch (e) {
      print('Cloudinary Exception: ${e.message}');
      throw 'tCloudinarysub'.tr;
    } catch (e) {
      throw 'tTextError'.tr;
    }
  }
}