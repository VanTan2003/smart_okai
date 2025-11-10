import 'package:flutter/material.dart';
import '../../../../../utils/constanst/colors.dart';
import '../../../../../utils/constanst/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class AddDeviceDialog extends StatefulWidget {
  const AddDeviceDialog({super.key});

  @override
  State<AddDeviceDialog> createState() => _AddDeviceDialogState();
}

class _AddDeviceDialogState extends State<AddDeviceDialog> {
  String? _selectedDevice;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDarkMode = THelperFunctions.isDarkMode(context);


    final double dialogWidth = screenWidth * 0.7;
    final double padding = screenWidth * 0.04;
    final double bodyFontSize = screenWidth * 0.01;
    final double iconSize = screenWidth * 0.06;
    final double buttonVerticalPadding = screenWidth * 0.035;

    final Color dialogBackgroundColor = isDarkMode ? TColors.darkerGrey : TColors.white;
    final Color headerFooterColor = TColors.primary;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: TSizes.md),
      child: SizedBox(
        width: dialogWidth,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(TSizes.borderRadiusLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                color: headerFooterColor,
                padding: EdgeInsets.symmetric(vertical: padding),
                child: Text(
                  "Thêm thiết bị mới",
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
              ),


              Flexible(
                child: SingleChildScrollView(
                  child: Container(
                    color: dialogBackgroundColor,
                    padding: EdgeInsets.all(padding),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Lựa chọn chủng loại thiết bị:",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: TSizes.spaceBtwItems),
                        _buildCustomRadioTile(
                          context: context,
                          value: "wifi",
                          groupValue: _selectedDevice,
                          title: "Thiết bị Wifi",
                          icon: Icons.wifi,
                          iconColor: TColors.primary,
                          fontSize: bodyFontSize,
                          iconSize: iconSize,
                          onChanged: (value) => setState(() => _selectedDevice = value),
                        ),
                        _buildCustomRadioTile(
                          context: context,
                          value: "ir",
                          groupValue: _selectedDevice,
                          title: "Thiết bị IR",
                          icon: Icons.settings_remote,
                          iconColor: TColors.success,
                          fontSize: bodyFontSize,
                          iconSize: iconSize,
                          onChanged: (value) => setState(() => _selectedDevice = value),
                        ),
                        _buildCustomRadioTile(
                          context: context,
                          value: "rf433",
                          groupValue: _selectedDevice,
                          title: "Thiết bị RF433",
                          icon: Icons.sensors,
                          iconColor: TColors.warning,
                          fontSize: bodyFontSize,
                          iconSize: iconSize,
                          onChanged: (value) => setState(() => _selectedDevice = value),
                        ),
                        const Divider(height: TSizes.spaceBtwSections, color: TColors.darkGrey),

                        // --- BUTTONS ---
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => Navigator.of(context).pop(),
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: TColors.grey),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(TSizes.borderRadiusMd),
                                  ),
                                  padding: EdgeInsets.symmetric(vertical: buttonVerticalPadding),
                                ),
                                child: Text("Hủy bỏ", style: Theme.of(context).textTheme.titleLarge),
                              ),
                            ),
                            const SizedBox(width: TSizes.spaceBtwItems),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  if (_selectedDevice != null) {
                                    Navigator.of(context).pop();
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(TSizes.borderRadiusMd),
                                  ),
                                  padding: EdgeInsets.symmetric(vertical: buttonVerticalPadding),
                                ),
                                child: Text("Thêm", style: Theme.of(context).textTheme.titleLarge),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              Container(
                width: double.infinity,
                color: headerFooterColor,
                padding: EdgeInsets.all(padding / 2),
                child: Text(
                  'OKAI Smart\nSmart AI, Smart life',
                  style: Theme.of(context).textTheme.titleSmall,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCustomRadioTile({
    required BuildContext context,
    required String value,
    required String? groupValue,
    required String title,
    required IconData icon,
    required Color iconColor,
    required double fontSize,
    required double iconSize,
    required ValueChanged<String?> onChanged,
  }) {
    return InkWell(
      onTap: () => onChanged(value),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: TSizes.xs),
        child: Row(
          children: [
            Radio<String>(
              value: value,
              groupValue: groupValue,
              onChanged: onChanged,
              activeColor: TColors.primary,
            ),
            Expanded(child: Text(title, style: Theme.of(context).textTheme.bodyLarge)),
            Icon(icon, color: iconColor, size: iconSize),
          ],
        ),
      ),
    );
  }
}