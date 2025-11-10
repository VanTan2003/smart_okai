import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/features/shop/screens/account_privacy/account_privacy.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/custom_shapes/containers/primary_header_containers.dart';
import '../../../../common/widgets/list_title/section_heading.dart';
import '../../../../common/widgets/list_title/settings_menu_title.dart';
import '../../../../common/widgets/list_title/user_profile_title.dart';
import '../../../../data/repositories/authentication/authentication_repostitory.dart';
import '../../../../utils/constanst/colors.dart';
import '../../../../utils/constanst/sizes.dart';
import '../../../shop/screens/cart/cart.dart';
import '../../../shop/screens/order/order.dart';
import '../../../shop/screens/vouchers/voucher_screen.dart';
import '../../../shop/screens/wishlist/wishlist.dart';
import '../address/address.dart';
import '../profile/profile.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TPrimaryHeaderContainer(
            child: Column(
              children: [
                ///Appbar
                TAppBar(
                  title: Text(
                    'tAccount'.tr,
                    style: Theme.of(context).textTheme.headlineMedium!.apply(color: TColors.white),
                  ),
                ),

                ///User profile
                TUserProfileTitle(onPressed: () => Get.to(() => const ProfileScreen())),
                const SizedBox(height: TSizes.spaceBtwSections / 2),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(TSizes.defaultSpace),
                child: Column(
                  children: [
                    /// Account Setting
                    TSectionHeading(title: 'tAccountSetting'.tr, showActionButton: false),
                    const SizedBox(height: TSizes.spaceBtwItems),
                    TSettingMenuTitle(icon: Iconsax.safe_home, title: 'tAddress'.tr, subTitle: 'tSet'.tr, onTap: () => Get.to(() => const UserAddressScreen())),
                    TSettingMenuTitle(icon: Iconsax.shopping_cart, title: 'tCart'.tr, subTitle: 'tAdd'.tr, onTap: () => Get.to(() => const CartScreen())),
                    TSettingMenuTitle(icon: Iconsax.heart, title: 'tWish'.tr, subTitle: 'tYour'.tr, onTap: () => Get.to(() => const FavouriteScreen())),
                    TSettingMenuTitle(icon: Iconsax.bag_tick, title: 'tOrder'.tr, subTitle: 'tIn'.tr, onTap: () => Get.to(() => const OrderScreen())),
                    TSettingMenuTitle(icon: Iconsax.discount_shape, title: 'tCoupons'.tr, subTitle: 'tList'.tr,onTap: () => Get.to(() => const DiscoverVouchersScreen())),
                    TSettingMenuTitle(icon: Iconsax.notification, title: 'tNotification'.tr, subTitle: 'tSetany'.tr),
                    TSettingMenuTitle(icon: Iconsax.security_card, title: 'tAccountPrivacy'.tr, subTitle: 'tManage'.tr,onTap: () => Get.to(() => const AccountPrivacyScreen())),

                    ///Appseting
                    const SizedBox(height: TSizes.spaceBtwSections),
                    TSectionHeading(title: 'tAppseting'.tr, showActionButton: false),
                    TSettingMenuTitle(
                      icon: Iconsax.moon,
                      title: Get.isDarkMode ? 'tLightMode'.tr : 'tDarkMode'.tr,
                      subTitle: 'tToggleTheme'.tr,
                      trailing: Switch(
                        value: Get.isDarkMode,
                        onChanged: (value) {
                          Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
                        },
                      ),
                    ),
                    TSettingMenuTitle(
                      icon: Iconsax.language_square,
                      title: 'tLanguage'.tr,
                      subTitle: Get.locale == const Locale('vi', 'VN') ? 'Tiếng Việt' : 'English',
                      trailing: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: Padding(
                          padding: const EdgeInsets.only(right: 10.0),
                          child: CountryFlag.fromCountryCode(
                            Get.locale == const Locale('vi', 'VN') ? 'VN' : 'GB',
                            height: 25,
                            width: 45,
                          ),
                        ),
                      ),
                      onTap: () {
                        if (Get.locale == const Locale('vi', 'VN')) {
                          Get.updateLocale(const Locale('en', 'US'));
                        } else {
                          Get.updateLocale(const Locale('vi', 'VN'));
                        }
                      },
                    ),
                    const SizedBox(height: TSizes.spaceBtwSections),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(onPressed:  () => _showLogoutModal(), child: Text('tLogout'.tr)),
                    ),
                    const SizedBox(height: TSizes.spaceBtwSections * 2.5)
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  _showLogoutModal() {
    final screenWidth = Get.width;

    final double dialogWidth = screenWidth * 0.85;
    final double buttonHeight = dialogWidth * 0.155;
    final double buttonWidth = dialogWidth * 0.3;
    final double titleFontSize = screenWidth * 0.055;
    final double contentFontSize = screenWidth * 0.035;
    final double buttonFontSize = screenWidth * 0.03;

    Get.dialog(
      AlertDialog(
        title: Text(
          'tLogout'.tr,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: titleFontSize, fontWeight: FontWeight.bold),
        ),
        content: SizedBox(
          width: dialogWidth,
          child: Text(
            'Are you sure, you want to Logout?'.tr,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: contentFontSize),
          ),
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: buttonHeight,
                width: buttonWidth,
                child: OutlinedButton(
                  onPressed: () => Get.back(),
                  child: Text('tCancel'.tr, style: TextStyle(fontSize: buttonFontSize)),
                ),
              ),
              SizedBox(width: TSizes.spaceBtwItems / 2),
              SizedBox(
                height: buttonHeight,
                width: buttonWidth,
                child: ElevatedButton(
                  onPressed: () => AuthenticationRepository.instance.logout(),
                  child: Text('Confirm'.tr, style: TextStyle(fontSize: buttonFontSize)),
                ),
              ),
            ],
          )
        ],
        actionsAlignment: MainAxisAlignment.center,
      ),
    );
  }
}


