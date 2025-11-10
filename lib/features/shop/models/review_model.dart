import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class ProductReviewModel {
  final String id;
  final String userId;
  final String userName;
  final String userProfileImage;
  final String productId;
  final double rating;
  final Map<String, String> comment;
  final List<String> images;
  final List<String> videoUrls;
  final Timestamp timestamp;
  final String? commentOriginalLang;

  ProductReviewModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userProfileImage,
    required this.productId,
    required this.rating,
    required this.comment,
    required this.images,
    required this.videoUrls,
    required this.timestamp,
    this.commentOriginalLang,
  });

  Map<String, dynamic> toMap() {
    return {
      'UserId': userId,
      'UserName': userName,
      'UserProfileImage': userProfileImage,
      'ProductId': productId,
      'Rating': rating,
      'Comment': comment,
      'comment_original_lang': commentOriginalLang,
      'Images': images,
      'VideoUrls': videoUrls,
      'Timestamp': timestamp,
    };
  }

  String getLocalizedComment() {
    if (comment.isEmpty) return '';
    final langCode = Get.locale?.languageCode ?? 'en';
    if (comment.containsKey(langCode)) {
      return comment[langCode]!;
    }
    if (comment.containsKey('en')) {
      return comment['en']!;
    }
    if (comment.isNotEmpty) {
      return comment.values.first;
    }
    return '';
  }

  factory ProductReviewModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data()!;
    return ProductReviewModel(
      id: document.id,
      userId: data['UserId'] ?? '',
      userName: data['UserName'] ?? '',
      userProfileImage: data['UserProfileImage'] ?? '',
      productId: data['ProductId'] ?? '',
      rating: (data['Rating'] ?? 0.0).toDouble(),
      comment: Map<String, String>.from(data['Comment'] ?? {}),
      images: List<String>.from(data['Images'] ?? []),
      videoUrls: data['VideoUrls'] is List
    ? List<String>.from(data['VideoUrls'])
        : data['VideoUrls'] != null
    ? [data['VideoUrls'].toString()]
        : [],
      timestamp: data['Timestamp'] as Timestamp,
    );
  }
}
