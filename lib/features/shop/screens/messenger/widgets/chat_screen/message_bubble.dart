// lib/features/shop/screens/messenger/widgets/chat_screen/enhanced_message_bubble.dart
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import 'package:project_okai/features/shop/screens/messenger/widgets/chat_screen/message_bubbles/offer_message_card.dart';
import 'package:project_okai/features/shop/screens/messenger/widgets/chat_screen/message_bubbles/product_message_card.dart';
import 'package:project_okai/features/shop/screens/messenger/widgets/chat_screen/message_bubbles/text_message_bubble.dart';
import 'package:project_okai/features/shop/screens/messenger/widgets/chat_screen/message_bubbles/voucher_message_card.dart';

import '../../../../../../../utils/constanst/colors.dart';
import '../../../../models/chat_models.dart';

class EnhancedMessageBubble extends StatelessWidget {
  final Message message;
  final bool isOwn;
  final User sender;

  const EnhancedMessageBubble({
    super.key,
    required this.message,
    required this.isOwn,
    required this.sender,
  });

  String _formatTime(DateTime dateTime) => DateFormat('HH:mm').format(dateTime);

  Widget _buildStatusIcon() {
    IconData icon;
    Color color = TColors.darkGrey;

    switch (message.status) {
      case MessageStatus.sending:
        return const SizedBox(
          width: 14,
          height: 14,
          child: CircularProgressIndicator(strokeWidth: 2, color: TColors.darkGrey),
        );
      case MessageStatus.sent:
        icon = Iconsax.tick_circle;
        break;
      case MessageStatus.delivered:
        icon = Iconsax.tick_circle5;
        break;
      case MessageStatus.read:
        icon = Iconsax.tick_circle5;
        color = TColors.primary;
        break;
    }
    return Icon(icon, size: 16, color: color);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        mainAxisAlignment: isOwn ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isOwn) ...[
            CircleAvatar(
              backgroundImage: CachedNetworkImageProvider(sender.avatar),
              radius: 16,
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: isOwn ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                _buildMessageContent(),
                const SizedBox(height: 4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isOwn) ...[
                      _buildStatusIcon(),
                      const SizedBox(width: 4),
                    ],
                    Text(
                      _formatTime(message.timestamp),
                      style: theme.textTheme.labelSmall?.copyWith(color: TColors.darkGrey.withOpacity(0.7)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageContent() {
    switch (message.type) {
      case MessageType.text:
        return TextMessageBubble(content: message.content, isOwn: isOwn);
      case MessageType.product:
        return ProductMessageCard(product: message.data!.product!);
      case MessageType.offer:
        return OfferMessageCard(offer: message.data!.offer!);
      case MessageType.voucher:
        return VoucherMessageCard(voucher: message.data!.voucher!);
      default:
        return const SizedBox.shrink();
    }
  }
}