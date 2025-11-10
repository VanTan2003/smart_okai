// lib/features/shop/screens/messenger/screens/widgets/chat_app_bar_title.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../../../utils/constanst/colors.dart';
import '../../../../../../utils/helpers/helper_functions.dart';
import '../../../../controllers/chat_controller.dart';
import '../../../../models/chat_models.dart';

class ChatAppBarTitle extends StatelessWidget {
  final Conversation conversation;

  const ChatAppBarTitle({super.key, required this.conversation});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = THelperFunctions.isDarkMode(context);
    // Sử dụng Consumer để lắng nghe thay đổi từ ChatProvider
    return Consumer<ChatProvider>(
      builder: (context, chatProvider, child) {
        final otherUser = conversation.participants
            .firstWhere((p) => p.id != chatProvider.currentUser.id);
        final isUserOnline = chatProvider.onlineUsers.contains(otherUser.id);
        final isTyping = chatProvider.isTyping[conversation.id] ?? false;

        return Row(
          children: [
            Hero(
              tag: 'avatar_${otherUser.id}',
              child: Stack(
                children: [
                  CircleAvatar(
                    backgroundImage: CachedNetworkImageProvider(otherUser.avatar),
                    radius: 22,
                  ),
                  if (isUserOnline)
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: TColors.success,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isDark ? TColors.dark : TColors.white,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    otherUser.name,
                    style: theme.textTheme.titleMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Text(
                      isTyping ? 'Đang nhập...' : (isUserOnline ? 'Đang hoạt động' : 'Offline'),
                      key: ValueKey(isTyping ? 'typing' : isUserOnline.toString()),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: isTyping ? TColors.primary : (isUserOnline ? TColors.success : TColors.darkGrey),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}