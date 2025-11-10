import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/shop/controllers/notification_controller.dart';
import '../../../../utils/constanst/colors.dart';
import '../../../../utils/constanst/responsive_size.dart'; // Import TResponsiveSize

class TCartNotificationicon extends StatelessWidget {
  const TCartNotificationicon({
    super.key,
    this.onPressed,
    required this.iconColor,
  });

  final VoidCallback? onPressed;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);

    final controller = Get.put(NotificationController());

    return Obx(() {
      return Stack(
        children: [
          IconButton(
            onPressed: onPressed ?? () {},
            icon: Icon(
              Icons.notifications_outlined,
              color: iconColor,
              size: TResponsiveSize.getSpacing(24), // Responsive icon size
            ),
            iconSize: TResponsiveSize.getSpacing(24), // Responsive button size
          ),
          Positioned(
            right: TResponsiveSize.getSpacing(0), // Responsive positioning
            top: TResponsiveSize.getSpacing(0), // Responsive positioning
            child: Container(
              width: TResponsiveSize.getSpacing(18), // Responsive width
              height: TResponsiveSize.getSpacing(18), // Responsive height
              decoration: BoxDecoration(
                color: TColors.black,
                borderRadius: BorderRadius.circular(
                  TResponsiveSize.getSpacing(100), // Responsive border radius
                ),
              ),
              child: Center(
                child: Text(
                  controller.notificationCount.value.toString(),
                  style: Theme.of(context).textTheme.labelLarge!.apply(
                    color: TColors.white,
                  ).copyWith(
                    fontSize: TResponsiveSize.getFontSize(10), // Responsive font size
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}