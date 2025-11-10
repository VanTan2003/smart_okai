import 'package:flutter/material.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

class ChatListFilters extends StatelessWidget {
  final String currentFilter;
  final ValueChanged<String> onFilterChanged;

  const ChatListFilters({
    super.key,
    required this.currentFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(child: _buildFilterChip('all', 'Tất cả', context)),
          const SizedBox(width: 12),
          Expanded(child: _buildFilterChip('unread', 'Chưa đọc', context)),
          const SizedBox(width: 12),
          Expanded(child: _buildFilterChip('pinned', 'Đã ghim', context)),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String filter, String label, BuildContext context) {
    final isSelected = currentFilter == filter;
    final isDark = THelperFunctions.isDarkMode(context);
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () => onFilterChanged(filter),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: double.infinity,
        decoration: BoxDecoration(
          color: isSelected ? TColors.primary : (isDark ? TColors.darkerGrey : TColors.white),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? TColors.primary : (isDark ? TColors.darkerGrey : TColors.grey.withOpacity(0.3)),
            width: 1,
          ),
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: TColors.primary.withOpacity(0.3),
              blurRadius: 4,
              offset: const Offset(0, 2),
            )
          ]
              : [],
        ),
        child: Center(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isSelected ? TColors.white : (isDark ? TColors.light : TColors.darkGrey),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}