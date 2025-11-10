import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

class MessageInputBar extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onSendMessage;
  final VoidCallback onToggleQuickActions;
  final bool isQuickActionsOpen;

  const MessageInputBar({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onSendMessage,
    required this.onToggleQuickActions,
    required this.isQuickActionsOpen,
  });

  @override
  State<MessageInputBar> createState() => _MessageInputBarState();
}

class _MessageInputBarState extends State<MessageInputBar> {
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onTextChanged() {
    final hasText = widget.controller.text.isNotEmpty;
    if (hasText != _hasText) {
      setState(() {
        _hasText = hasText;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: isDark ? TColors.dark : TColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Nút mở Quick Actions
              IconButton(
                onPressed: widget.onToggleQuickActions,
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: TColors.primary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Iconsax.add, color: TColors.primary, size: 24),
                ),
              ),
              const SizedBox(width: 8),

              // Trường nhập văn bản
              Expanded(
                child: TextField(
                  controller: widget.controller,
                  focusNode: widget.focusNode,
                  onTap: () {
                    if (widget.isQuickActionsOpen) widget.onToggleQuickActions();
                  },
                  decoration: InputDecoration(
                    hintText: 'Nhắn tin...',
                    hintStyle: theme.textTheme.bodyMedium?.copyWith(color: TColors.darkGrey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(color: theme.primaryColor, width: 1.5),
                    ),
                    filled: true,
                    fillColor: isDark ? TColors.darkerGrey : TColors.lightContainer,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    suffixIcon: IconButton(
                      onPressed: () {},
                      icon: const Icon(Iconsax.happyemoji, color: TColors.darkGrey, size: 22),
                    ),
                  ),
                  style: theme.textTheme.titleSmall,
                  minLines: 1,
                  maxLines: 5,
                  textCapitalization: TextCapitalization.sentences,
                ),
              ),
              const SizedBox(width: 8),

              // Nút Gửi hoặc Ghi âm
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, animation) {
                  return ScaleTransition(scale: animation, child: child);
                },
                child: _hasText
                    ? _buildSendButton()
                    : _buildMicButton(isDark),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSendButton() {
    return IconButton(
      key: const ValueKey('send_button'),
      onPressed: widget.onSendMessage,
      icon: Container(
        padding: const EdgeInsets.all(12),
        decoration: const BoxDecoration(
          color: TColors.primary,
          shape: BoxShape.circle,
        ),
        child: const Icon(Iconsax.send_1, color: TColors.white, size: 20),
      ),
    );
  }

  Widget _buildMicButton(bool isDark) {
    return IconButton(
      key: const ValueKey('mic_button'),
      onPressed: () {
      },
      icon: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isDark ? TColors.darkerGrey : TColors.lightContainer,
          shape: BoxShape.circle,
        ),
        child: const Icon(Iconsax.microphone, color: TColors.darkGrey, size: 20),
      ),
    );
  }
}