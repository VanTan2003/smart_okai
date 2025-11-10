import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/dashboard/models/device_model.dart';
import 'package:project_okai/features/shop/screens/messenger/messenger_screen.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

import '../../../../../../../utils/constanst/responsive_size.dart';

class MessagesCard extends StatelessWidget {
  final List<Message> recentMessages;
  final Function(int) onMarkMessageAsRead;

  const MessagesCard({
    super.key,
    required this.recentMessages,
    required this.onMarkMessageAsRead,
  });

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: EdgeInsets.all(TResponsiveSize.getSpacing(24)),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(TResponsiveSize.getSpacing(12)),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [TColors.successColor, TColors.secondaryBlue]),
                    borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(12)),
                  ),
                  child: Icon(Icons.chat_bubble_outline, color: TColors.white, size: TResponsiveSize.getSpacing(20)),
                ),
                SizedBox(width: TResponsiveSize.getSpacing(10)),
                Expanded(
                  child: Text('Tin nhắn gần đây'.tr, style: theme.textTheme.titleLarge?.copyWith(
                      fontSize: TResponsiveSize.getFontSize(16)
                  )),
                ),
                SizedBox(width: TResponsiveSize.getSpacing(20)),
                TextButton(
                  onPressed:  () => Get.to(() => const MessengerScreen()),
                  child: Text('Xem tất cả'.tr, style: theme.textTheme.labelMedium?.copyWith(
                      color: TColors.successColor,
                      fontWeight: FontWeight.w600,
                      fontSize: TResponsiveSize.getFontSize(10)
                  )),
                )
              ],
            ),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: recentMessages.length,
              separatorBuilder: (context, index) => SizedBox(height: TResponsiveSize.getSpacing(16)),
              itemBuilder: (context, index) {
                final message = recentMessages[index];
                return _MessageItemCard(
                  message: message,
                  onTap: () => onMarkMessageAsRead(message.id),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageItemCard extends StatefulWidget {
  final Message message;
  final VoidCallback onTap;

  const _MessageItemCard({
    required this.message,
    required this.onTap,
  });

  @override
  State<_MessageItemCard> createState() => _MessageItemCardState();
}

class _MessageItemCardState extends State<_MessageItemCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(milliseconds: 200), vsync: this);
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.02).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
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
    final isDark = THelperFunctions.isDarkMode(context);

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      onTap: () {
        HapticFeedback.lightImpact();
        widget.onTap();
      },
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              padding: EdgeInsets.all(TResponsiveSize.getSpacing(16)),
              decoration: BoxDecoration(
                color: isDark ? TColors.black : TColors.lightBackground,
                borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(16)),
              ),
              child: Row(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: TResponsiveSize.getWidth(48),
                        height: TResponsiveSize.getWidth(48),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: widget.message.type == 'order'
                                ? [TColors.primaryBlue, TColors.secondaryBlue]
                                : [TColors.warningColor, TColors.primaryPurple],
                          ),
                          borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(16)),
                        ),
                        child: Icon(
                          widget.message.type == 'order' ? Icons.local_shipping_outlined : Icons.star_outline,
                          color: TColors.white,
                          size: TResponsiveSize.getSpacing(20),
                        ),
                      ),
                      if (widget.message.unread)
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            width: TResponsiveSize.getSpacing(16),
                            height: TResponsiveSize.getSpacing(16),
                            decoration: BoxDecoration(
                              color: TColors.errorColor,
                              borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(8)),
                              border: Border.all(color: TColors.white, width: 2),
                            ),
                          ),
                        ),
                    ],
                  ),
                  SizedBox(width: TResponsiveSize.getSpacing(16)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                widget.message.sender,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  fontSize: TResponsiveSize.getFontSize(14),
                                  fontWeight: widget.message.unread ? FontWeight.bold : FontWeight.w600,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(widget.message.time, style: theme.textTheme.labelMedium?.copyWith(
                                fontSize: TResponsiveSize.getFontSize(11)
                            )),
                          ],
                        ),
                        SizedBox(height: TResponsiveSize.getSpacing(4)),
                        Text(
                          widget.message.message,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontSize: TResponsiveSize.getFontSize(12),
                            color: widget.message.unread ? theme.textTheme.bodyMedium?.color : TColors.textSecondary,
                          ),
                        ),
                        if (widget.message.unread) ...[
                          SizedBox(height: TResponsiveSize.getSpacing(8)),
                          Row(
                            children: [
                              Container(
                                width: TResponsiveSize.getSpacing(6),
                                height: TResponsiveSize.getSpacing(6),
                                decoration: const BoxDecoration(color: TColors.errorColor, shape: BoxShape.circle),
                              ),
                              SizedBox(width: TResponsiveSize.getSpacing(8)),
                              Text(
                                'Tin nhắn mới'.tr,
                                style: theme.textTheme.labelSmall?.copyWith(
                                    color: TColors.errorColor,
                                    fontWeight: FontWeight.w600,
                                    fontSize: TResponsiveSize.getFontSize(10)
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}