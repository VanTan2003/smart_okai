import 'package:get/get.dart';

class NotificationController extends GetxController {
  static NotificationController get instance => Get.find();

  final notificationCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  void fetchNotifications() {
    notificationCount.value = 3;
  }

  void markAsRead() {
    if (notificationCount.value > 0) {
      notificationCount.value--;
    }
  }
}