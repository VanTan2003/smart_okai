import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/utils/constanst/colors.dart';

import '../../../../../../../utils/constanst/responsive_size.dart';

class SmartHomeStatsCard extends StatelessWidget {
  final int totalDevices;
  final int activeDevices;

  const SmartHomeStatsCard({
    super.key,
    required this.totalDevices,
    required this.activeDevices,
  });

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context); // Khởi tạo helper
    return Card(
      child: Padding(
        padding: EdgeInsets.all(TResponsiveSize.getSpacing(24)),
        child: Row(
          children: [
            _StatItem(
              label: 'TỔNG THIẾT BỊ'.tr,
              count: totalDevices.toString(),
              gradient: const LinearGradient(colors: [TColors.primaryBlue, TColors.primaryPurple]),
            ),
            _StatItem(
              label: 'ĐANG HOẠT ĐỘNG'.tr,
              count: activeDevices.toString(),
              gradient: const LinearGradient(colors: [TColors.successColor, TColors.secondaryBlue]),
            ),
            Container(
              width: TResponsiveSize.getWidth(64),
              height: TResponsiveSize.getWidth(64),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [TColors.primaryBlue, TColors.primaryPurple],
                ),
                borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(16)),
                boxShadow: [
                  BoxShadow(
                    color: TColors.primaryBlue.withOpacity(0.3),
                    offset: Offset(0, TResponsiveSize.getSpacing(4)),
                    blurRadius: TResponsiveSize.getSpacing(16),
                  ),
                ],
              ),
              child: Icon(Icons.analytics_outlined, color: Colors.white, size: TResponsiveSize.getSpacing(32)),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String count;
  final Gradient gradient;

  const _StatItem({
    required this.label,
    required this.count,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context); // Khởi tạo helper
    final theme = Theme.of(context);
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelMedium?.copyWith(
              letterSpacing: 0.8,
              fontSize: TResponsiveSize.getFontSize(10)
          )),
          SizedBox(height: TResponsiveSize.getSpacing(8)),
          ShaderMask(
            shaderCallback: (bounds) => gradient.createShader(bounds),
            child: Text(
              count,
              style: theme.textTheme.displaySmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: TResponsiveSize.getFontSize(27)
              ),
            ),
          ),
        ],
      ),
    );
  }
}