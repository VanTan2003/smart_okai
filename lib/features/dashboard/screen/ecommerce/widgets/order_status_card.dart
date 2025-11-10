import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/shop/screens/order/order.dart';
import 'package:project_okai/utils/constanst/colors.dart';

import '../../../../../../../utils/constanst/responsive_size.dart';
import '../../../../shop/controllers/order_controller.dart';

class OrderStatusCard extends StatelessWidget {
  const OrderStatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context); // Khởi tạo helper
    final theme = Theme.of(context);
    final controller = OrderController.instance;

    return Obx(() {
      final orderStats = controller.getOrderStats();

      return Card(
        child: Padding(
          padding: EdgeInsets.all(TResponsiveSize.getSpacing(20)),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(TResponsiveSize.getSpacing(10)),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [TColors.primaryBlue, TColors.secondaryBlue]),
                      borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(10)), // Giảm từ 12
                    ),
                    child: Icon(
                      Icons.local_shipping_outlined,
                      color: TColors.white,
                      size: TResponsiveSize.getSpacing(18), // Giảm từ 20
                    ),
                  ),
                  SizedBox(width: TResponsiveSize.getSpacing(10)), // Giảm từ 10
                  Expanded(
                    child: Text(
                      'Đơn hàng của bạn'.tr,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontSize: TResponsiveSize.getFontSize(16), // Giảm từ 17
                      ),
                    ),
                  ),
                  SizedBox(width: TResponsiveSize.getSpacing(20)),
                  TextButton(
                    onPressed: () => Get.to(() => const OrderScreen()),
                    child: Text(
                      'Xem tất cả'.tr,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: TColors.primaryBlue,
                        fontWeight: FontWeight.w600,
                        fontSize: TResponsiveSize.getFontSize(10),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: TResponsiveSize.getSpacing(20)),
              Row(
                children: [
                  Expanded(child: _OrderStatusItem(
                    icon: Icons.schedule,
                    label: 'Chờ xác nhận'.tr,
                    count: orderStats['pending'] ?? 0,
                    color: TColors.warningColor,
                  )),
                  Expanded(child: _OrderStatusItem(
                    icon: Icons.local_shipping_outlined,
                    label: 'Đang giao'.tr,
                    count: orderStats['shipping'] ?? 0,
                    color: TColors.primaryBlue,
                  )),
                  Expanded(child: _OrderStatusItem(
                    icon: Icons.check_circle_outline,
                    label: 'Hoàn thành'.tr,
                    count: orderStats['completed'] ?? 0,
                    color: TColors.successColor,
                  )),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}

class _OrderStatusItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final int count;
  final Color color;

  const _OrderStatusItem({
    required this.icon,
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  State<_OrderStatusItem> createState() => _OrderStatusItemState();
}

class _OrderStatusItemState extends State<_OrderStatusItem> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(milliseconds: 200), vsync: this);
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context); // Khởi tạo helper
    final theme = Theme.of(context);
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      onTap: () => HapticFeedback.lightImpact(),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Column(
              children: [
                Container(
                  width: TResponsiveSize.getWidth(48), // Giảm từ 56
                  height: TResponsiveSize.getWidth(48),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        widget.color.withOpacity(0.15),
                        widget.color.withOpacity(0.05),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(12)), // Giảm từ 16
                    border: Border.all(color: widget.color.withOpacity(0.2)),
                  ),
                  child: Icon(
                    widget.icon,
                    color: widget.color,
                    size: TResponsiveSize.getSpacing(18), // Giảm từ 24
                  ),
                ),
                SizedBox(height: TResponsiveSize.getSpacing(10)), // Giảm từ 12
                Text(
                  widget.label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: TResponsiveSize.getFontSize(10), // Giảm từ 12
                  ),
                ),
                SizedBox(height: TResponsiveSize.getSpacing(4)),
                Text(
                  widget.count.toString(),
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: widget.color,
                    fontWeight: FontWeight.bold,
                    fontSize: TResponsiveSize.getFontSize(16), // Giảm từ 24
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}