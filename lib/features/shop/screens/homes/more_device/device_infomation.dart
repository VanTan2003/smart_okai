import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/common/widgets/appbar/appbar.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

import '../../../../../utils/constanst/colors.dart';
import '../../../../../utils/constanst/sizes.dart';

class DeviceInformation extends StatefulWidget {
  const DeviceInformation({super.key});

  @override
  State<DeviceInformation> createState() => _DeviceInformationScreenState();
}

class _DeviceInformationScreenState extends State<DeviceInformation>
    with TickerProviderStateMixin {
  bool _copied = false;
  late AnimationController _slideController;
  late AnimationController _pulseController;
  late Animation<double> _slideAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _slideAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
        CurvedAnimation(parent: _slideController, curve: Curves.easeOut));

    _pulseAnimation = Tween<double>(begin: 1.0, end: 0.8).animate(
        CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));

    _slideController.forward();
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _slideController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _copyToClipboard() async {
    await Clipboard.setData(const ClipboardData(text: 'ESP32-AABBCCDD1122'));
    if (mounted) {
      setState(() => _copied = true);
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _copied = false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);

    final screenWidth = MediaQuery.of(context).size.width;
    const double designWidth = 375.0;
    final double scaleFactor = (screenWidth / designWidth).clamp(0.85, 1.2);

    double scale(double size) => size * scaleFactor;

    return Scaffold(
      appBar: TAppBar(
        title: Text('Thông tin thiết bị',
            style: Theme.of(context).textTheme.headlineSmall),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(scale(TSizes.defaultSpace)),
          child: AnimatedBuilder(
            animation: _slideAnimation,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, 32 * _slideAnimation.value),
                child: Opacity(
                  opacity: 1 - _slideAnimation.value,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildHeroSection(isDark, scale),
                      SizedBox(height: scale(TSizes.spaceBtwSections)),
                      _buildInfoSection(isDark, scale),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection(bool isDark, double Function(double) scale) {
    return Container(
      padding: EdgeInsets.all(scale(TSizes.lg)),
      decoration: BoxDecoration(
        color: isDark ? TColors.darkerGrey : TColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(scale(TSizes.cardRadiusLg)),
        border: Border.all(
          color: isDark ? TColors.darkGrey : TColors.primary.withOpacity(0.1),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: scale(55),
                height: scale(55),
                decoration: BoxDecoration(
                  color: TColors.primary,
                  borderRadius: BorderRadius.circular(scale(TSizes.borderRadiusLg)),
                ),
                child: Icon(Iconsax.flash_1,
                    color: TColors.white, size: scale(32)),
              ),
              SizedBox(width: scale(TSizes.spaceBtwItems)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: scale(4)),
                    Text('Đèn Phòng Khách',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: scale(15))),
                    SizedBox(height: scale(TSizes.spaceBtwItems)),
                    Text('Smart LED Bulb',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: scale(11))),
                  ],
                ),
              ),
              Container(
                padding:
                EdgeInsets.symmetric(horizontal: scale(12), vertical: scale(6)),
                decoration: BoxDecoration(
                  color: TColors.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(scale(TSizes.buttonRadius)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: scale(8),
                      height: scale(8),
                      decoration: const BoxDecoration(
                          color: TColors.success, shape: BoxShape.circle),
                    ),
                    SizedBox(width: scale(6)),
                    Text('Trực tuyến',
                        style: Theme.of(context)
                            .textTheme
                            .labelLarge
                            ?.copyWith(color: TColors.success, fontSize: scale(11))),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: scale(TSizes.spaceBtwSections)),
          Row(
            children: [
              _buildStatCard('Độ sáng', '85%', isDark, scale),
              SizedBox(width: scale(TSizes.spaceBtwItems)),
              _buildStatCard('Tiêu thụ', '12W', isDark, scale),
              SizedBox(width: scale(TSizes.spaceBtwItems)),
              _buildStatCard('Thời gian', '3h 24m', isDark, scale),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, bool isDark, double Function(double) scale) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: scale(TSizes.md)),
        decoration: BoxDecoration(
          color: isDark ? TColors.darkContainer : TColors.white,
          borderRadius: BorderRadius.circular(scale(TSizes.borderRadiusLg)),
          boxShadow: [
            BoxShadow(
              color: TColors.darkGrey.withOpacity(0.5),
              blurRadius: 20,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(label, style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: scale(11))),
            SizedBox(height: scale(TSizes.xs)),
            Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: scale(15))),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection(bool isDark, double Function(double) scale) {
    return Container(
      padding: EdgeInsets.all(scale(TSizes.lg)),
      decoration: BoxDecoration(
        color: isDark ? TColors.darkerGrey : TColors.white,
        borderRadius: BorderRadius.circular(scale(TSizes.cardRadiusLg * 1.5)),
        boxShadow: [
          BoxShadow(
            color: TColors.darkGrey.withOpacity(0.5),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Thông tin thiết bị',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontSize: scale(17))),
          SizedBox(height: scale(TSizes.spaceBtwSections - 3)),
          _buildInfoRow(
            scale: scale,
            icon: Iconsax.tag,
            iconColor: TColors.primary,
            iconBgColor: TColors.primary.withOpacity(0.1),
            label: 'DEVICE ID',
            value: 'ESP32-AABBCCDD1122',
            trailing: IconButton(
              onPressed: _copyToClipboard,
              icon: Icon(
                _copied ? Iconsax.tick_circle5 : Iconsax.copy,
                size: scale(20),
                color: _copied ? TColors.success : TColors.darkGrey,
              ),
            ),
          ),
          SizedBox(height: scale(TSizes.spaceBtwItems)),
          _buildInfoRow(
            scale: scale,
            icon: Iconsax.location,
            iconColor: TColors.success,
            iconBgColor: TColors.success.withOpacity(0.1),
            label: 'VỊ TRÍ',
            value: 'Phòng khách',
          ),
          SizedBox(height: scale(TSizes.spaceBtwItems)),
          _buildInfoRow(
            scale: scale,
            icon: Iconsax.wifi,
            iconColor: const Color(0xFF8B5CF6),
            iconBgColor: const Color(0xFF8B5CF6).withOpacity(0.1),
            label: 'KẾT NỐI',
            value: 'WiFi - Tín hiệu mạnh',
            trailing: _buildPulseDot(TColors.success, scale),
          ),
          SizedBox(height: scale(TSizes.spaceBtwItems)),
          _buildInfoRow(
            scale: scale,
            icon: Iconsax.activity,
            iconColor: TColors.warning,
            iconBgColor: TColors.warning.withOpacity(0.1),
            label: 'TRẠNG THÁI',
            value: 'Đang hoạt động',
            trailing: _buildPulseDot(TColors.success, scale),
          ),
          SizedBox(height: scale(TSizes.spaceBtwItems)),
          _buildFirmwareSection(isDark, scale),
        ],
      ),
    );
  }

  Widget _buildPulseDot(Color color, double Function(double) scale) {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _pulseAnimation.value,
          child: Container(
            width: scale(8),
            height: scale(8),
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        );
      },
    );
  }

  Widget _buildInfoRow({
    required double Function(double) scale,
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String label,
    required String value,
    Widget? trailing,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: scale(TSizes.md), vertical: scale(TSizes.sm)),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(scale(TSizes.borderRadiusLg)),
        boxShadow: [
          BoxShadow(
            color: TColors.darkGrey.withOpacity(0.5),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: scale(42),
            height: scale(42),
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(scale(TSizes.borderRadiusMd)),
            ),
            child: Icon(icon, color: iconColor, size: scale(20)),
          ),
          SizedBox(width: scale(TSizes.spaceBtwItems)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: scale(11))),
                SizedBox(height: scale(4)),
                Text(
                  value,
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(
                      fontSize: scale(13),
                      fontFamily: label == 'DEVICE ID' ? 'monospace' : null,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  Widget _buildFirmwareSection(bool isDark, double Function(double) scale) {
    return Container(
      padding: EdgeInsets.all(scale(TSizes.md)),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(scale(TSizes.borderRadiusLg)),
        boxShadow: [
          BoxShadow(
            color: TColors.darkGrey.withOpacity(0.5),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: scale(42),
                height: scale(42),
                decoration: BoxDecoration(
                  color: TColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(scale(TSizes.borderRadiusMd)),
                ),
                child: Icon(Iconsax.cpu_setting, color: TColors.primary, size: scale(22)),
              ),
              SizedBox(width: scale(TSizes.spaceBtwItems)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('FIRMWARE', style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: scale(11))),
                    SizedBox(height: scale(2)),
                    Text('Phiên bản 1.2.5',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: scale(13), fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Iconsax.document_download, size: scale(16)),
                style: IconButton.styleFrom(
                  backgroundColor: TColors.primary,
                  foregroundColor: TColors.white,
                  padding: EdgeInsets.symmetric(horizontal: scale(TSizes.md), vertical: scale(TSizes.sm)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(scale(TSizes.borderRadiusMd)),
                  ),
                ),
              )
            ],
          ),
          SizedBox(height: scale(TSizes.spaceBtwItems)),
          Text(
            'Phiên bản mới nhất: 1.3.0 • Cải thiện hiệu suất và bảo mật',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: scale(11)),
          ),
        ],
      ),
    );
  }
}
