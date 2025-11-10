import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../utils/constanst/colors.dart';
import '../../../../../utils/constanst/sizes.dart';


class SettingDevice extends StatelessWidget {
  const SettingDevice({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(
        showBackArrow: true,
        title: Text('tSettingAppBarTitle'.tr),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: TColors.accent,
                    child: Icon(Iconsax.cpu, size: 40, color: TColors.primary),
                  ),
                  const SizedBox(height: TSizes.sm),
                  Text('tSettingDeviceNameExample'.tr,
                      style: Theme.of(context).textTheme.titleLarge),
                  Text('tSettingStatusActive'.tr,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: TColors.success,
                      )
                  ),
                ],
              ),
            ),
            _buildSectionHeader(context, 'tSettingSectionControls'.tr),
            _buildSettingTile(
              icon: Iconsax.edit,
              title: 'tDeviceCardRename'.tr,
              subtitle: 'tSampleDeviceName'.tr,
              onTap: () {  },
            ),
            _buildSettingTile(
              icon: Iconsax.buliding,
              title: 'tSettingLocation'.tr,
              subtitle: 'tSampleDeviceLocation'.tr,
              onTap: () {  },
            ),
            _buildSettingTile(
              icon: Iconsax.notification,
              title: 'tSettingNotifications'.tr,
              subtitle: 'tSettingNotificationSubtitle'.tr,
              trailing: Switch(value: false, onChanged: (v) {}),
            ),
            _buildSettingTile(
              icon: Iconsax.flash_1,
              title: 'tSettingPowerOnState'.tr,
              subtitle: 'tSettingPowerOnStateSubtitle'.tr,
              onTap: () {
              },
            ),

            _buildSectionHeader(context, 'tSettingSectionInfo'.tr),
            _buildSettingTile(
              icon: Iconsax.cpu_setting,
              title: 'tDeviceInfoFirmwareVersion'.tr,
              subtitle: 'tSampleDeviceFirmware'.tr,
            ),
            _buildSettingTile(
              icon: Iconsax.wifi,
              title: 'tSettingNetworkInfo'.tr,
              subtitle: 'tSampleDeviceMac'.tr,
              onTap: () {  },
            ),
            _buildSettingTile(
              icon: Iconsax.share,
              title: 'tDeviceCardShare'.tr,
              subtitle: 'tSampleDeviceShareCount'.tr,
              onTap: () {},
            ),

            Divider(height: TSizes.spaceBtwSections * 1.5),

            /// Xóa thiết bị
            _buildSettingTile(
              icon: Iconsax.trash,
              title: 'tDeviceCardDelete'.tr,
              titleColor: TColors.error,
              onTap: () {
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Color? titleColor,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: TColors.primary),
      title: Text(title,
          style: TextStyle(
              color: titleColor ?? TColors.textPrimary,
              fontWeight: FontWeight.w500)),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: trailing ?? const Icon(Iconsax.arrow_right_3, size: 18),
      onTap: onTap,
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(top: TSizes.spaceBtwSections, bottom: TSizes.sm),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: TColors.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}