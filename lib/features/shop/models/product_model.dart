import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';


class ProductModel {
  final String id;
  final Map<String, String> name;
  final Map<String, String> description;
  final List<String> images;
  final int price;
  final int sale;
  final int stock;
  final RatingSummaryModel ratingSummary;
  final Timestamp? date;
  final List<Map<String, dynamic>> specifications;
  final Map<String, String> notes;

  ProductModel({
    this.date,
    required this.id,
    required this.name,
    required this.description,
    required this.images,
    required this.price,
    required this.sale,
    required this.stock,
    required this.ratingSummary,
    required this.specifications,
    required this.notes,
  });

  String getLocalizedName() {
    return name[Get.locale?.languageCode] ?? name['en'] ?? '';
  }

  String getLocalizedDescription() {
    return description[Get.locale?.languageCode] ?? description['en'] ?? '';
  }

  String getLocalizedNotes() {
    return notes[Get.locale?.languageCode] ?? notes['en'] ?? '';
  }

  factory ProductModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
    if (document.data() == null) throw "Dữ liệu sản phẩm không tồn tại!";
    final data = document.data()!;
    return ProductModel(
      id: document.id,
      name: Map<String, String>.from(data['name'] ?? {}),
      description: Map<String, String>.from(data['description'] ?? {}),
      images: List<String>.from(data['images'] ?? []),
      price: data['price'] ?? 0,
      sale: data['sale'] ?? 0,
      stock: data['stock'] ?? 0,
      ratingSummary: RatingSummaryModel.fromMap(data['ratingSummary'] ?? {}),
      date: data['date'] as Timestamp?,
      specifications: List<Map<String, dynamic>>.from(data['specifications'] ?? []),
      notes: Map<String, String>.from(data['notes'] ?? {}),
    );
  }
}
class RatingSummaryModel {
  final double average;
  final int totalCount;
  final Map<String, int> distribution;

  RatingSummaryModel({
    required this.average,
    required this.totalCount,
    required this.distribution,
  });

  factory RatingSummaryModel.fromMap(Map<String, dynamic> map) {
    return RatingSummaryModel(
      average: (map['average'] ?? 0.0).toDouble(),
      totalCount: map['totalCount'] ?? 0,
      distribution: Map<String, int>.from(map['distribution'] ?? {}),
    );
  }
}
