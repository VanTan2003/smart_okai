import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class PromotionModel {
  final String? id;
  final Map<String, String> title;         // Song ngữ
  final Map<String, String> description;   // Song ngữ
  final String discountType;
  final double discountValue;
  final double minPurchaseAmount;
  final DateTime validUntil;
  final bool isUrgent;
  final bool isActive;
  final int usageLimit;
  final int timesUsed;
  final Timestamp? createdAt;

  PromotionModel({
    this.id,
    required this.title,
    required this.description,
    required this.discountType,
    required this.discountValue,
    required this.minPurchaseAmount,
    required this.validUntil,
    required this.isUrgent,
    required this.isActive,
    required this.usageLimit,
    required this.timesUsed,
    this.createdAt,
  });

  // ✅ Lấy title theo ngôn ngữ hiện tại
  String getLocalizedTitle() {
    return title[Get.locale?.languageCode] ?? title['en'] ?? '';
  }

  // ✅ Lấy description theo ngôn ngữ hiện tại
  String getLocalizedDescription() {
    return description[Get.locale?.languageCode] ?? description['en'] ?? '';
  }

  factory PromotionModel.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> document) {
    if (document.data() == null) throw "Dữ liệu khuyến mãi không tồn tại!";

    final data = document.data()!;

    return PromotionModel(
      id: document.id,
      title: Map<String, String>.from(data['title'] ?? {}),
      description: Map<String, String>.from(data['description'] ?? {}),
      discountType: data['discountType'] ?? '',
      discountValue: (data['discountValue'] as num?)?.toDouble() ?? 0.0,
      minPurchaseAmount: (data['minPurchaseAmount'] as num?)?.toDouble() ?? 0.0,
      validUntil: (data['validUntil'] as Timestamp).toDate(),
      isUrgent: data['isUrgent'] ?? false,
      isActive: data['isActive'] ?? true,
      usageLimit: data['usageLimit'] ?? 0,
      timesUsed: data['timesUsed'] ?? 0,
      createdAt: data['createdAt'] as Timestamp?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'discountType': discountType,
      'discountValue': discountValue,
      'minPurchaseAmount': minPurchaseAmount,
      'validUntil': Timestamp.fromDate(validUntil),
      'isUrgent': isUrgent,
      'isActive': isActive,
      'usageLimit': usageLimit,
      'timesUsed': timesUsed,
      'createdAt': createdAt ?? FieldValue.serverTimestamp(),
    };
  }
}
