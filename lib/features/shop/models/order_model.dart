import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

import '../../../utils/constanst/enums.dart';
import '../../personalization/models/address_model.dart';
import 'cart_item_model.dart';

class OrderModel  {
  String? documentId;
  final String id;
  final String userId;
  final OrderStatus status;
  final double totalAmount;
  final DateTime orderDate;
  final String paymentMethod;
  final AddressModel? address;
  final DateTime? deliveryDate;
  final List<CartItemModel> items;

  OrderModel({
    this.documentId,
    required this.id,
    this.userId = '',
    required this.status,
    required this.items,
    required this.totalAmount,
    required this.orderDate,
    this.paymentMethod = 'Paypal',
    this.address,
    this.deliveryDate,
  });

  String get formattedOrderDate => THelperFunctions.getFormattedDate(orderDate);

  String get formattedDeliveryDate => deliveryDate != null ? THelperFunctions.getFormattedDate(deliveryDate!):'';

  String get orderStatusText {
    switch (status) {
      case OrderStatus.pending:
        return 'tStatusPending'.tr;            // Chờ xác nhận
      case OrderStatus.awaitingPickup:
        return 'tStatusAwaitingPickup'.tr;     // Chờ lấy hàng
      case OrderStatus.shipping:
        return 'tStatusShipping'.tr;           // Đang vận chuyển
      case OrderStatus.delivering:
        return 'tStatusDelivering'.tr;         // Đang giao
      case OrderStatus.delivered:
        return 'tStatusDelivered'.tr;          // Đã giao
      case OrderStatus.reviewing:
        return 'tStatusReviewing'.tr;          // Đánh giá
      case OrderStatus.cancelled:
        return 'tStatusCancelled'.tr;          // Đã hủy
      case OrderStatus.returned:
        return 'tStatusReturned'.tr;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'status': status.toString(),
      'totalAmount': totalAmount,
      'orderDate': orderDate,
      'paymentMethod': paymentMethod,
      'address': address?.toJson(),
      'deliveryDate': deliveryDate,
      'items': items.map((item) => item.toJson()).toList(),
    };
  }
  factory OrderModel.fromSnapshot(DocumentSnapshot snapshot) {
    final data = snapshot.data() as Map<String, dynamic>;

    return OrderModel(
      documentId: snapshot.id,
      id: data['id'] as String,
      userId: data['userId'] as String,
      status: OrderStatus.values.firstWhere((e) => e.toString() == data['status']),
      totalAmount: data['totalAmount'] as double,
      orderDate: (data['orderDate'] as Timestamp).toDate(),
      paymentMethod: data['paymentMethod'] as String,
      address: AddressModel.fromMap(data['address'] as Map<String, dynamic>),
      deliveryDate: data['deliveryDate'] == null ? null : (data['deliveryDate'] as Timestamp).toDate(),
      items: (data['items'] as List<dynamic>).map((itemData) => CartItemModel.fromJson(itemData as Map<String, dynamic>)).toList(),
    );
  }
}