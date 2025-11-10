import 'package:flutter/material.dart';
import '../../../../../../utils/constanst/colors.dart';
import '../../../models/category.dart';
import '../widgets/category_sidebar_widget.dart';
import '../widgets/device_card_widget.dart';
import '../widgets/empty_state_widget.dart';

class ManualTab extends StatelessWidget {
  final List<Category> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final ScrollController? sidebarScrollController;

  const ManualTab({
    Key? key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    this.sidebarScrollController,
  }) : super(key: key);

  Category get currentCategory => categories.firstWhere(
        (cat) => cat.id == selectedCategory,
    orElse: () => categories[0],
  );

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CategorySidebarWidget(
          categories: categories,
          selectedCategory: selectedCategory,
          onCategorySelected: onCategorySelected,
          scrollController: sidebarScrollController,
        ),
        Expanded(child: _buildDeviceGrid()),
      ],
    );
  }

  Widget _buildDeviceGrid() {
    return Container(
      color: TColors.white,
      child: currentCategory.items.isNotEmpty
          ? GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.95,
        ),
        itemCount: currentCategory.items.length,
        itemBuilder: (context, index) {
          final item = currentCategory.items[index];
          return DeviceCardWidget(
            item: item,
            onTap: () {},
          );
        },
      )
          : const EmptyStateWidget(),
    );
  }
}