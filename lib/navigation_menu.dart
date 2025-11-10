import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/dashboard/screen/dashboard_screen.dart';
import 'package:project_okai/features/shop/screens/messenger/messenger_screen.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

import 'features/personalization/screens/settings/setttings.dart';
import 'features/shop/screens/homes/homes.dart';
import 'features/shop/screens/product/product.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final dark = THelperFunctions.isDarkMode(context);

    return Theme(
      data: Theme.of(context).copyWith(
        navigationBarTheme: NavigationBarThemeData(
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: dark ? TColors.white : TColors.primary,
              );
            }
            return TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: dark ? TColors.white.withOpacity(0.5) : TColors.darkGrey,
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return IconThemeData(
                color: dark ? TColors.white : TColors.primary,
              );
            }
            return IconThemeData(
              color: dark ? TColors.white.withOpacity(0.5) : TColors.darkGrey,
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
            backgroundColor: dark ? TColors.black : Colors.white,
            indicatorColor: dark
                ? TColors.white.withOpacity(0.1)
                : TColors.primary.withOpacity(0.1),
            onDestinationSelected: (index) => controller.selectedIndex.value = index,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            destinations: [
              ///Home
              NavigationDestination(
                icon: Icon(Icons.home, size: 18),
                label: 'tHome'.tr,
              ),
              ///DashBoard
              NavigationDestination(
                icon: Icon(Icons.dashboard, size: 18),
                label: 'tDashBoard'.tr,
              ),
              ///Product
              NavigationDestination(
                icon: Icon(Icons.shopping_bag, size: 18),
                label: 'tProduct'.tr,
              ),
              ///Messages
              NavigationDestination(
                icon: Icon(Icons.message, size: 18),
                label: 'tMessages'.tr,
              ),
              ///profile
              NavigationDestination(
                icon: Icon(Icons.person, size: 18),
                label: 'tProfile'.tr,
              ),
            ],
          ),
        ),
        body: Obx(() => controller.screens[controller.selectedIndex.value]),
      ),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  final screens = [
    const HomeScreen(),
    const HomePage(),
    const ProductScreen(),
    const MessengerScreen(),
    const SettingScreen(),
  ];
}