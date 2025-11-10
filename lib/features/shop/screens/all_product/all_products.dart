import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/common/widgets/appbar/appbar.dart';
import 'package:project_okai/common/widgets/layouts/gird_layout.dart';
import 'package:project_okai/common/widgets/product_cart/product_cards/product_card_vertical.dart';
import 'package:project_okai/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:project_okai/features/shop/controllers/product_controller.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/utils/constanst/sizes.dart';

class AllProducts extends StatefulWidget {
  const AllProducts({super.key});

  @override
  State<AllProducts> createState() => _AllProductsState();
}

class _AllProductsState extends State<AllProducts> {
  final controller = ProductController.instance;

  @override
  void initState() {
    controller.selectedAllProductsSortOption.value = 'Name';
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.applyAllProductsSort('Name');
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final sortOptions = ['Name', 'HigherPrice', 'LowerPrice', 'Sale', 'Newest', 'Popularity'];

    return Scaffold(
      appBar: TAppBar(
        showBackArrow: true,
        title: Text('tAllProduct'.tr, style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          children: [
            /// Dropdown
            Obx(
                  () => DropdownSearch<String>(
                popupProps: PopupProps.menu(
                  showSearchBox: false,
                  fit: FlexFit.loose,
                  menuProps: MenuProps(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(TSizes.cardRadiusLg),
                    ),
                  ),
                ),
                items: sortOptions,
                itemAsString: (String value) {
                  switch (value) {
                    case 'Name': return 'tNameS'.tr;
                    case 'HigherPrice': return 'tHPrice'.tr;
                    case 'LowerPrice': return 'tLPrice'.tr;
                    case 'Sale': return 'tSale'.tr;
                    case 'Newest': return 'tNewest'.tr;
                    case 'Popularity': return 'tPopularity'.tr;
                    default: return value;
                  }
                },
                selectedItem: controller.selectedAllProductsSortOption.value,
                onChanged: (value) {
                  if (value != null) {
                    controller.applyAllProductsSort(value);
                  }
                },
                dropdownDecoratorProps: DropDownDecoratorProps(
                  dropdownSearchDecoration: InputDecoration(
                    prefixIcon: const Icon(Iconsax.sort),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(TSizes.inputFieldRadius),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(TSizes.inputFieldRadius),
                      borderSide: const BorderSide(color: TColors.darkGrey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(TSizes.inputFieldRadius),
                      borderSide: const BorderSide(color: TColors.primary, width: 2),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwSections),

            /// Products
            Expanded(
              child: SingleChildScrollView(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return TGridLayout(itemCount: 6, itemBuilder: (_, __) => const VerticalProductShimmer());
                  }
                  if (controller.allProducts.isEmpty) {
                    return Center(child: Text('tNoProductsFound'.tr));
                  }
                  return TGridLayout(
                    itemCount: controller.allProducts.length,
                    itemBuilder: (_, index) => TProductCardVertical(product: controller.allProducts[index]),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}