import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/shop/controllers/product_controller.dart';
import 'package:project_okai/features/shop/screens/product/widgets/product_appbar.dart';
import 'package:project_okai/features/shop/screens/product/widgets/promo_slider1.dart';
import 'package:project_okai/features/shop/screens/product/widgets/promo_slider2.dart';
import '../../../../common/widgets/custom_shapes/containers/primary_header_containers.dart';
import '../../../../common/widgets/custom_shapes/containers/search_container.dart';
import '../../../../common/widgets/layouts/gird_layout.dart';
import '../../../../common/widgets/product_cart/product_cards/product_card_vertical.dart';
import '../../../../common/widgets/shimmers/vertical_product_shimmer.dart';
import '../../../../common/widgets/texts/section_heading.dart';
import '../../../../utils/constanst/sizes.dart';
import '../all_product/all_products.dart';
import '../search/search.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductController());
    final searchController = TextEditingController();
    return Scaffold(
      body: Column(
        children: [
          TPrimaryHeaderContainer(
            child: Column(
              children: [
                ///Appbar
                const TProductAppBar(),
                const SizedBox(height: TSizes.spaceBtwSections),
                ///Searchbar
                TSearchContainer(
                  text: 'tSearch'.tr,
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
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(TSizes.defaultSpace),
                child: Column(
                  children: [
                    const TPromoSlider1(),
                    const SizedBox(height: TSizes.spaceBtwSections),

                    TSectionHeading(title: 'tPopularProducts'.tr,
                        onPressed: () => Get.to(() => const AllProducts())),
                    const SizedBox(height: TSizes.spaceBtwItems),
                    Obx(() {
                      if (controller.isLoading.value) {
                        return TGridLayout(itemCount: 4, itemBuilder: (_,
                            __) => const VerticalProductShimmer());
                      }
                      if (controller.popularProducts.isEmpty) {
                        return Center(child: Text('tNoPopularProductsFound'.tr, style: Theme.of(context).textTheme.bodyMedium));
                      }
                      return TGridLayout(
                        itemCount: controller.popularProducts.length,
                        itemBuilder: (_, index) =>
                            TProductCardVertical(
                                product: controller.popularProducts[index]),
                      );
                    }),
                    const SizedBox(height: TSizes.spaceBtwSections),

                    const TPromoSlider2(),
                    const SizedBox(height: TSizes.spaceBtwSections),

                    TSectionHeading(title: 'tNewestProducts'.tr,
                        onPressed: () => Get.to(() => const AllProducts())),
                    const SizedBox(height: TSizes.spaceBtwItems),
                    Obx(() {
                      if (controller.isLoading.value) {
                        return TGridLayout(itemCount: 4, itemBuilder: (_,
                            __) => const VerticalProductShimmer());
                      }
                      if (controller.newestProducts.isEmpty) {
                        return Center(child: Text('tNoNewProductsFound'.tr,style: Theme.of(context).textTheme.bodyMedium));
                      }
                      return TGridLayout(
                        itemCount: controller.newestProducts.length,
                        itemBuilder: (_, index) =>
                            TProductCardVertical(
                                product: controller.newestProducts[index]),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}