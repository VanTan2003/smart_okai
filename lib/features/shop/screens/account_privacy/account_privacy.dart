import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/shop/screens/account_privacy/widgets/change_name.dart';
import 'package:project_okai/features/shop/screens/account_privacy/widgets/change_password.dart';
import 'package:project_okai/features/shop/screens/account_privacy/widgets/change_phone.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/list_title/section_heading.dart';
import '../../../../common/widgets/list_title/settings_menu_title.dart';
import '../../../../utils/constanst/sizes.dart';
import '../../../personalization/controllers/user_controller.dart';
import '../../../personalization/screens/profile/profile.dart';

class AccountPrivacyScreen extends StatelessWidget {
  const AccountPrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller=UserController.instance;
    return Scaffold(
      appBar: TAppBar(
        title: Text(
          'tAccountAndSecurityTitle'.tr,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TSectionHeading(
                title: 'tAccountSection'.tr,
                showActionButton: false,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),

              TSettingMenuTitle(
                icon: Iconsax.user,
                title: 'tMyProfileTitle'.tr,
                subTitle: 'tMyProfileSubtitle'.tr,
                onTap: () => Get.to(() => const ProfileScreen()),
              ),
              Obx(
                    () => TSettingMenuTitle(
                  icon: Iconsax.personalcard,
                  title: 'tUsernameTitle'.tr,
                  subTitle: controller.user.value.userName,
                  onTap: () => Get.to(() => const ChangeNameScreen()),
                ),
              ),
              Obx(
                    () => TSettingMenuTitle(
                  icon: Iconsax.call,
                  title: 'tPhoneTitle'.tr,
                  subTitle: controller.user.value.phoneNumber,
                  onTap: () => Get.to(() => const ChangePhoneNumberScreen()),
                ),
              ),
              Obx(
                    () {
                  final title = controller.hasPassword.value
                      ? 'tChangePasswordTitle'.tr
                      : 'tCreatePasswordTitle'.tr;
                  final subTitle = controller.hasPassword.value
                      ? 'tChangePasswordSubtitle'.tr
                      : 'tCreatePasswordSubtitle'.tr;

                  return TSettingMenuTitle(
                    icon: Iconsax.lock,
                    title: title,
                    subTitle: subTitle,
                    onTap: () {
                      controller.checkIfUserHasPassword();
                      Get.to(() => const ChangePasswordScreen());
                    },
                  );
                },
              ),

              const SizedBox(height: TSizes.spaceBtwSections),

              TSectionHeading(
                title: 'tSecuritySection'.tr,
                showActionButton: false,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),

              TSettingMenuTitle(
                icon: Iconsax.activity,
                title: 'tCheckAccountActivityTitle'.tr,
                subTitle: 'tCheckAccountActivitySubtitle'.tr,
                onTap: () {},
              ),
              TSettingMenuTitle(
                icon: Iconsax.devices,
                title: 'tManageLoginDevicesTitle'.tr,
                subTitle: 'tManageLoginDevicesSubtitle'.tr,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}