import 'package:get/get.dart';

enum TextSizes { small, medium, large }
enum OrderStatus {
  pending,
  awaitingPickup,
  shipping,
  delivering,
  delivered,
  reviewing,
  cancelled,
  returned }
extension OrderStatusExtension on OrderStatus {
  String get orderStatusText {
    switch (this) {
      case OrderStatus.pending:
        return 'tStatusPending'.tr;
      case OrderStatus.awaitingPickup:
        return 'tStatusAwaitingPickup'.tr;
      case OrderStatus.shipping:
        return 'tStatusShipping'.tr;
      case OrderStatus.delivering:
        return 'tStatusDelivering'.tr;
      case OrderStatus.delivered:
        return 'tStatusDelivered'.tr;
      case OrderStatus.reviewing:
        return 'tStatusReviewing'.tr;
      case OrderStatus.cancelled:
        return 'tStatusCancelled'.tr;
      case OrderStatus.returned:
        return 'tStatusReturned'.tr;
    }
  }
}
enum PaymentMethods { paypal, googlePay, applePay, visa, masterCard, creditCard, paystack, razorPay, paytm }
enum PaymentType { cashOnDelivery, card }
enum ConnectionStatus { offline, wifi, bluetooth }