import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/shop/screens/product/product.dart';
import 'package:project_okai/utils/constanst/colors.dart';

import '../../../../../../../utils/constanst/responsive_size.dart';

class EcommerceSectionHeader extends StatelessWidget {
  const EcommerceSectionHeader({super.key});

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(TResponsiveSize.getSpacing(24)),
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
              color: TColors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(12)),
              border: Border.all(
                color: TColors.white.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Icon(Icons.shopping_bag_outlined, color: TColors.white, size: TResponsiveSize.getSpacing(24)),
          ),
          SizedBox(width: TResponsiveSize.getSpacing(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Mua sắm'.tr, style: theme.textTheme.headlineMedium?.copyWith(
                    color: TColors.white,
                    fontSize: TResponsiveSize.getFontSize(16)
                )),
                SizedBox(height: TResponsiveSize.getSpacing(8)),
                Text(
                  'Đơn hàng và khuyến mãi'.tr,
                  style: theme.textTheme.bodyMedium?.copyWith(
                      color: TColors.white.withOpacity(0.85),
                      fontSize: TResponsiveSize.getFontSize(10)
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => Get.to(() => const ProductScreen()),
            child: Container(
              padding: EdgeInsets.symmetric(
                  horizontal: TResponsiveSize.getSpacing(16),
                  vertical: TResponsiveSize.getSpacing(10)
              ),
              decoration: BoxDecoration(
                color: TColors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(20)),
                border: Border.all(color: TColors.white.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.trending_up, size: TResponsiveSize.getSpacing(16), color: TColors.white),
                  SizedBox(width: TResponsiveSize.getSpacing(8)),
                  Text(
                    'Xem shop'.tr,
                    style: theme.textTheme.labelLarge?.copyWith(
                        color: TColors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: TResponsiveSize.getFontSize(10)
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}