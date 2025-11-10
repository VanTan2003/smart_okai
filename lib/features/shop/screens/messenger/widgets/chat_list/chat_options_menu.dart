import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';
import '../../../../models/chat_models.dart';
import '../../../../controllers/chat_controller.dart';

void showChatOptionsMenu(BuildContext context, Conversation conversation) {
  final isDark = THelperFunctions.isDarkMode(context);

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (BuildContext bc) {
      return Container(
        decoration: BoxDecoration(
          color: isDark ? TColors.darkerGrey : TColors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(top: 12, bottom: 8),
                decoration: BoxDecoration(
                  color: TColors.darkGrey.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              _buildOption(
                context: context,
                icon: conversation.isPinned ? Icons.push_pin_rounded : Icons.push_pin_outlined,
                title: conversation.isPinned ? 'Bỏ ghim' : 'Ghim tin nhắn',
                onTap: () {
                  context.read<ChatProvider>().togglePinConversation(conversation.id);
                  Navigator.of(context).pop();
                },
              ),
              if (conversation.unreadCount == 0)
                _buildOption(
                  context: context,
                  icon: Icons.mark_chat_unread_outlined,
                  title: 'Đánh dấu là chưa đọc',
                  onTap: () {
                    context.read<ChatProvider>().markConversationUnread(conversation.id);
                    Navigator.of(context).pop();
                  },
                ),
              if (conversation.unreadCount > 0)
                _buildOption(
                  context: context,
                  icon: Icons.mark_chat_read_outlined,
                  title: 'Đánh dấu là đã đọc',
                  onTap: () {
                    context.read<ChatProvider>().markMessagesRead(conversation.id);
                    Navigator.of(context).pop();
                  },
                ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Divider(height: 1),
              ),
              _buildOption(
                context: context,
                icon: Icons.delete_outline,
                title: 'Xóa đoạn chat',
                isDestructive: true,
                onTap: () {
                  Navigator.of(context).pop();
                  _showDeleteConfirmationDialog(context, conversation);
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      );
    },
  );
}

Widget _buildOption({
  required BuildContext context,
  required IconData icon,
  required String title,
  required VoidCallback onTap,
  bool isDestructive = false,
}) {
  final theme = Theme.of(context);
  final color = isDestructive ? TColors.error : theme.textTheme.bodyLarge?.color;

  return InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 16),
          Text(title, style: theme.textTheme.bodyLarge?.copyWith(color: color)),
        ],
      ),
    ),
  );
}

void _showDeleteConfirmationDialog(BuildContext context, Conversation conversation) {
  showDialog(
    context: context,
    builder: (BuildContext ctx) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Xác nhận xóa', style: Theme.of(context).textTheme.headlineSmall),
        content: Text('Bạn có chắc chắn muốn xóa cuộc trò chuyện này không?', style: Theme.of(context).textTheme.bodyMedium),
        actions: <Widget>[
          TextButton(
            child: const Text('Hủy', style: TextStyle(color: TColors.darkGrey, fontWeight: FontWeight.w500)),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: TColors.error.withOpacity(0.1),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Xóa', style: TextStyle(color: TColors.error, fontWeight: FontWeight.w600)),
            onPressed: () {
              context.read<ChatProvider>().deleteConversation(conversation.id);
              Navigator.of(ctx).pop();
            },
          ),
        ],
      );
    },
  );
}