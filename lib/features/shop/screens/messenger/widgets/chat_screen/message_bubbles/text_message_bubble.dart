// lib/features/shop/screens/messenger/widgets/chat_screen/message_bubbles/text_message_bubble.dart
import 'package:flutter/material.dart';
import '../../../../../../../utils/constanst/colors.dart';
import '../../../../../../../utils/helpers/helper_functions.dart';

class TextMessageBubble extends StatelessWidget {
  final String content;
  final bool isOwn;

  const TextMessageBubble({super.key, required this.content, required this.isOwn});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = THelperFunctions.isDarkMode(context);

    final bubbleColor = isOwn ? TColors.primary : (isDark ? TColors.darkerGrey : TColors.white);
    final textColor = isOwn ? TColors.white : (isDark ? TColors.light : TColors.dark);

    return Container(
      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: bubbleColor,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(20),
          topRight: const Radius.circular(20),
          bottomLeft: Radius.circular(isOwn ? 20 : 6),
          bottomRight: Radius.circular(isOwn ? 6 : 20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        content,
        style: theme.textTheme.bodyMedium?.copyWith(color: textColor, height: 1.4),
      ),
    );
  }
}