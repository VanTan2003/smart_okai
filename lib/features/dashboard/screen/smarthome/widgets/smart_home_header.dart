import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/utils/constanst/colors.dart';

import '../../../../../../../utils/constanst/responsive_size.dart';

class SmartHomeHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const SmartHomeHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    final theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.all(TResponsiveSize.getSpacing(20)),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [TColors.primaryBlue, TColors.primaryPurple],
        ),
        borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(16)),
        boxShadow: [
          BoxShadow(
            color: TColors.primaryBlue.withOpacity(0.25),
            offset: Offset(0, TResponsiveSize.getSpacing(8)),
            blurRadius: TResponsiveSize.getSpacing(24),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: TResponsiveSize.getWidth(48),
            height: TResponsiveSize.getWidth(48),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(12)),
              border: Border.all(color: Colors.white.withOpacity(0.3)),
            ),
            child: Icon(icon, color: Colors.white, size: TResponsiveSize.getSpacing(24)),
          ),
          SizedBox(width: TResponsiveSize.getSpacing(16)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                      color: TColors.white,
                      fontSize: TResponsiveSize.getFontSize(16)
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: TResponsiveSize.getSpacing(8)),
                Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withOpacity(0.85),
                      fontSize: TResponsiveSize.getFontSize(10)
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: TResponsiveSize.getSpacing(20)),
          TextButton(
            onPressed: onTap,
            child: Text(
             'Xem tất cả'.tr,
              style: theme.textTheme.labelLarge?.copyWith(
                  color: TColors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: TResponsiveSize.getFontSize(10)
              ),
            ),
          )
        ],
      ),
    );
  }
}