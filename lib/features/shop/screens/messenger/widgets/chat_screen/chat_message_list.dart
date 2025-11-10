import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../utils/constanst/colors.dart';
import '../../../../../../utils/helpers/helper_functions.dart';
import '../../../../controllers/chat_controller.dart';
import 'message_bubble.dart';

class ChatMessageList extends StatelessWidget {
  final ScrollController scrollController;

  const ChatMessageList({super.key, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();
    final isDark = THelperFunctions.isDarkMode(context);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            (isDark ? TColors.dark : TColors.lightGrey).withOpacity(0.0),
            (isDark ? TColors.dark : TColors.lightGrey).withOpacity(0.3),
          ],
        ),
      ),
      child: ListView.builder(
        controller: scrollController,
        padding: const EdgeInsets.symmetric(vertical: 16),
        itemCount: chatProvider.currentChatMessages.length,
        itemBuilder: (context, index) {
          final message = chatProvider.currentChatMessages[index];
          final sender = chatProvider.findUserById(message.senderId) ?? chatProvider.currentUser;
          final isOwn = message.senderId == chatProvider.currentUser.id;

          // Animation cho từng tin nhắn
          return TweenAnimationBuilder<double>(
            duration: Duration(milliseconds: 300 + (index * 20)), // Hiệu ứng so le
            tween: Tween(begin: 0.0, end: 1.0),
            builder: (context, value, child) {
              return Transform.translate(
                offset: Offset(0, 20 * (1 - value)),
                child: Opacity(
                  opacity: value,
                  child: EnhancedMessageBubble(
                    message: message,
                    isOwn: isOwn,
                    sender: sender,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}