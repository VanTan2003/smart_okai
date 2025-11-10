import 'package:get/get.dart';

class CartItemModel {
  String productId;
  Map<String, String> name;
  double price;
  String? image;
  int quantity;
  bool isSelected;
  bool isReviewed;

  CartItemModel({
    required this.productId,
    required this.quantity,
    required this.name,
    this.image,
    this.price = 0.0,
    this.isSelected = false,
    this.isReviewed = false,
  });

  String getLocalizedName() {
    return name[Get.locale?.languageCode] ?? name['en'] ?? '';
  }

  static CartItemModel empty() =>
      CartItemModel(productId: '', quantity: 0, name: {});

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'name': name,
      'price': price,
      'image': image,
      'quantity': quantity,
      'isReviewed': isReviewed,
    };
  }

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      productId: json['productId'],
      name: Map<String, String>.from(json['name']),
      price: (json['price'] as num? ?? 0).toDouble(),
      image: json['image'],
      quantity: json['quantity'],
      isReviewed: json['isReviewed'] ?? false,
    );
  }
}
