import 'package:flutter/material.dart';
import 'package:project_okai/features/dashboard/screen/header/widgets/header_appbar.dart';
import 'package:project_okai/features/shop/screens/search/search.dart';
import 'package:project_okai/utils/constanst/sizes.dart';
import 'package:get/get.dart';

import '../../../../../../common/widgets/custom_shapes/containers/primary_header_containers.dart';
import '../../../../../../common/widgets/custom_shapes/containers/search_container.dart';
import '../../../shop/controllers/product_controller.dart';

class HeaderScreen extends StatefulWidget {

  const HeaderScreen({
    super.key,
  });

  @override
  State<HeaderScreen> createState() => _HeaderScreenState();
}

class _HeaderScreenState extends State<HeaderScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  final TextEditingController searchController = TextEditingController();
  final controller = Get.put(SearchController());

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeOut));
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductController());
    return FadeTransition(
      opacity: _fadeAnimation,
      child: TPrimaryHeaderContainer(
        child: Column(
          children: [
            TProductAppBar1(
            ),
            const SizedBox(height: TSizes.spaceBtwSections),

            TSearchContainer(
              text: 'Tìm kiếm sản phẩm hoặc thiết bị...'.tr,
              controller: searchController,
              onIconPressed: () {
                final query = searchController.text;
                if (query.isNotEmpty) {
                  controller.searchProducts(query);
                  Get.to(() => SearchResultsScreen(query: query));
                }
              },
            ),
            const SizedBox(height: TSizes.spaceBtwSections),
          ],
        ),
      ),
    );
  }
}
