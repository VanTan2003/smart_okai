import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/constanst/colors.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import 'homescreen/home_screen.dart';
import 'notification_screen/notification_screen.dart';
import 'smart_screen/smart_screen.dart';

class CustomBottomNavigation extends StatelessWidget {
  const CustomBottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController1());
    final isDark = THelperFunctions.isDarkMode(context);

    return Theme(
      data: Theme.of(context).copyWith(
        navigationBarTheme: NavigationBarThemeData(
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: isDark ? TColors.white : TColors.primary,
              );
            }
            return TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: isDark ? TColors.white.withOpacity(0.5) : TColors.darkGrey,
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return IconThemeData(
                color: isDark ? TColors.white : TColors.primary,
              );
            }
            return IconThemeData(
              color: isDark ? TColors.white.withOpacity(0.5) : TColors.darkGrey,
            );
          }),
        ),
      ),
      child: Scaffold(
        bottomNavigationBar: Obx(
              () => NavigationBar(
            height: 60,
            elevation: 0,
            selectedIndex: controller.selectedIndex.value,
            backgroundColor: isDark ? TColors.black : Colors.white,
            indicatorColor: isDark
                ? TColors.white.withOpacity(0.1)
                : TColors.primary.withOpacity(0.1),
            onDestinationSelected: (index) => controller.selectedIndex.value = index,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            destinations: [
              ///Home
              NavigationDestination(
                icon: Icon(Icons.home_rounded, size: 18),
                label: 'Nhà',
              ),
              ///DashBoard
              NavigationDestination(
                icon: Icon(Icons.lightbulb_outline_rounded, size: 18),
                label: 'Thông minh',
              ),
              ///Product
              NavigationDestination(
                icon: Icon(Icons.apps_rounded, size: 18),
                label: 'Thông báo',
              ),
            ],
          ),
        ),
        body: Obx(() => controller.screens[controller.selectedIndex.value]),
      ),
    );
  }
}

class NavigationController1 extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  final screens = [
    const SmartHomeScreen(),
    const SmartScreen(),
    const NotificationScreen(),
  ];
}

class PlaceholderScreen extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Color> gradient;

  const PlaceholderScreen({
    super.key,
    required this.title,
    required this.icon,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF0F9FF), Color(0xFFFEF3C7), Color(0xFFFFE4E6)],
        ),
      ),
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: gradient),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: gradient[0].withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Icon(icon, size: 48, color: Colors.white),
              ),
              const SizedBox(height: 24),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Tính năng đang được phát triển',
                style: TextStyle(fontSize: 15, color: Color(0xFF64748B)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}