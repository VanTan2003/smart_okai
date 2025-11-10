import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../utils/constanst/colors.dart';
import '../../../../../../utils/helpers/helper_functions.dart';
import '../../../../models/chat_models.dart';

class EnhancedQuickActions extends StatelessWidget {
  final Function(MessageType, String, MessageData?) onSendMessage;
  final UserRole userRole;
  final VoidCallback onClose;

  const EnhancedQuickActions({
    super.key,
    required this.onSendMessage,
    required this.userRole,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final actions = _getActions(userRole);
    final theme = Theme.of(context);
    final isDark = THelperFunctions.isDarkMode(context);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? TColors.darkerGrey : TColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: TColors.darkGrey.withOpacity(0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: actions.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 1.1,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemBuilder: (context, index) {
              final action = actions[index];
              return _buildEnhancedActionItem(
                theme,
                action['label']!,
                action['icon']!,
                index,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedActionItem(ThemeData theme, String label, IconData icon, int index) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 200 + (index * 50)),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Opacity(
            opacity: value,
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          TColors.primary.withOpacity(0.15),
                          TColors.primary.withOpacity(0.1),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: TColors.primary.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(
                      icon,
                      size: 24,
                      color: TColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    label,
                    style: theme.textTheme.labelMedium,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  List<Map<String, dynamic>> _getActions(UserRole userRole) {
    final List<Map<String, dynamic>> actions = [
      {'label': 'Thư viện', 'icon': Iconsax.gallery},
      {'label': 'Máy ảnh', 'icon': Iconsax.camera},
      {'label': 'Đơn hàng', 'icon': Iconsax.receipt_2_1},
    ];

    if (userRole == UserRole.seller) {
      actions.addAll([
        {'label': 'Sản phẩm', 'icon': Iconsax.shop},
        {'label': 'Voucher', 'icon': Iconsax.ticket_discount},
        {'label': 'Trả lời nhanh', 'icon': Iconsax.message_edit},
      ]);
    } else {
      actions.add({'label': 'Trả giá', 'icon': Iconsax.money_send});
    }
    return actions;
  }
}