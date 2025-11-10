import 'package:flutter/material.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

class ChatSearchBar extends StatelessWidget {
  final TextEditingController controller;

  const ChatSearchBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? TColors.darkerGrey : TColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: 'Tìm kiếm cuộc trò chuyện...',
          hintStyle: theme.textTheme.bodyMedium?.copyWith(color: TColors.darkGrey),
          prefixIcon: Container(
            margin: const EdgeInsets.only(left: 12, top: 6, bottom: 6, right: 8),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: TColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_rounded,
              color: TColors.primary,
              size: 20,
            ),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 12,
          ),
        ),
        style: theme.textTheme.bodyLarge,
      ),
    );
  }
}