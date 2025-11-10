import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/shop/controllers/voucher_controller.dart';
import 'package:project_okai/features/shop/screens/vouchers/voucher_screen.dart';
import 'package:project_okai/utils/constanst/colors.dart';

import '../../../../../../../utils/constanst/responsive_size.dart';
import '../../../../shop/models/voucher_model.dart';

class PromotionsCard extends StatelessWidget {
  final List<PromotionModel> promotions;
  final int availableCoupons;

  const PromotionsCard({
    super.key,
    required this.promotions,
    required this.availableCoupons,
  });

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context); // Khởi tạo helper
    final voucherController = VoucherController.instance;
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: EdgeInsets.all(TResponsiveSize.getSpacing(24.0)),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(TResponsiveSize.getSpacing(12)),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [TColors.primaryPurple, TColors.errorColor]),
                    borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(12)),
                  ),
                  child: Icon(Icons.local_offer_outlined, color: TColors.white, size: TResponsiveSize.getSpacing(20)),
                ),
                SizedBox(width: TResponsiveSize.getSpacing(10)),
                Expanded(child: Text('Khuyến mãi hot'.tr, style: theme.textTheme.titleLarge?.copyWith(
                    fontSize: TResponsiveSize.getFontSize(16),
                ))),
                SizedBox(width: TResponsiveSize.getSpacing(25)),
                TextButton(
                  onPressed: () => Get.to(() => const DiscoverVouchersScreen()),
                  child: Text('Xem tất cả'.tr, style: theme.textTheme.labelMedium?.copyWith(
                      color: TColors.error,
                      fontWeight: FontWeight.w600,
                      fontSize: TResponsiveSize.getFontSize(10)
                  )),
                ),
              ],
            ),
            Obx(
                  () => ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: promotions.length,
                separatorBuilder: (context, index) => SizedBox(height: TResponsiveSize.getSpacing(12)),
                itemBuilder: (context, index) {
                  final promo = promotions[index];
                  return PromotionItemCard(
                    promotion: promo,
                    controller: voucherController,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PromotionItemCard extends StatefulWidget {
  final PromotionModel promotion;
  final VoucherController controller;

  const PromotionItemCard({
    required this.promotion,
    required this.controller,
  });

  @override
  State<PromotionItemCard> createState() => _PromotionItemCardState();
}

class _PromotionItemCardState extends State<PromotionItemCard> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(duration: const Duration(milliseconds: 150), vsync: this);
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.02).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    final theme = Theme.of(context);
    final color = TColors.errorColor;
    return Obx(() {
      final isSaved = widget.controller.isVoucherSaved(widget.promotion.id!);
      final buttonText = isSaved ? 'Dùng ngay'.tr : 'Lưu'.tr;
      final onButtonTap = isSaved ? () { Get.snackbar('Thông báo', 'Điều hướng đến trang sử dụng voucher...'); }
          : () { if (widget.promotion.id != null) { widget.controller.saveVoucher(widget.promotion.id!); }};

      return GestureDetector(
        onTapDown: (_) => _animationController.forward(),
        onTapUp: (_) => _animationController.reverse(),
        onTapCancel: () => _animationController.reverse(),
        onTap: () => HapticFeedback.lightImpact(),
        child: AnimatedBuilder(
          animation: _scaleAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                padding: EdgeInsets.all(TResponsiveSize.getSpacing(20)),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [color.withOpacity(0.08), color.withOpacity(0.05)],
                  ),
                  borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(16)),
                  border: Border.all(color: color.withOpacity(0.2)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(widget.promotion.getLocalizedTitle(), style: theme.textTheme.titleMedium?.copyWith(
                                    color: color,
                                    fontWeight: FontWeight.bold,
                                    fontSize: TResponsiveSize.getFontSize(14)
                                )),
                              ),
                            ],
                          ),
                          SizedBox(height: TResponsiveSize.getSpacing(8)),
                          Text(widget.promotion.getLocalizedDescription(), style: theme.textTheme.bodyMedium?.copyWith(
                              color: TColors.textSecondary,
                              fontSize: TResponsiveSize.getFontSize(12)
                          )),
                          SizedBox(height: TResponsiveSize.getSpacing(8)),
                          Text(
                            "⏰ Hết hạn: ${widget.promotion.validUntil.day}/${widget.promotion.validUntil.month}",
                            style: theme.textTheme.labelLarge?.copyWith(
                                color: color,
                                fontWeight: FontWeight.w600,
                                fontSize: TResponsiveSize.getFontSize(12)
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: TResponsiveSize.getSpacing(20)),
                    Column(
                      children: [
                        Text(
                          widget.promotion.discountType == 'freeship' ? 'FREE' : '${widget.promotion.discountValue.toInt()}%',
                          style: theme.textTheme.headlineMedium?.copyWith(
                              color: color,
                              fontWeight: FontWeight.bold,
                              fontSize: TResponsiveSize.getFontSize(22)
                          ),
                        ),
                        SizedBox(height: TResponsiveSize.getSpacing(12)),
                        GestureDetector(
                          onTap: onButtonTap,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: TResponsiveSize.getSpacing(20),
                                vertical: TResponsiveSize.getSpacing(10)
                            ),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [color, color.withOpacity(0.8)]),
                              borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(20)),
                              boxShadow: [
                                BoxShadow(
                                  color: color.withOpacity(0.3),
                                  offset: Offset(0, TResponsiveSize.getSpacing(4)),
                                  blurRadius: TResponsiveSize.getSpacing(12),
                                ),
                              ],
                            ),
                            child: Text(
                              buttonText,
                              style: theme.textTheme.labelMedium?.copyWith(
                                  color: TColors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: TResponsiveSize.getFontSize(11)
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }
}