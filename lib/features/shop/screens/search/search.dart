import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/common/widgets/appbar/appbar.dart';
import 'package:project_okai/common/widgets/layouts/gird_layout.dart';
import 'package:project_okai/common/widgets/product_cart/product_cards/product_card_vertical.dart';
import 'package:project_okai/features/shop/controllers/product_controller.dart';
import 'package:project_okai/utils/constanst/sizes.dart';

import '../../../../utils/constanst/colors.dart';

class SearchResultsScreen extends StatelessWidget {
  const SearchResultsScreen({super.key, required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    final controller = ProductController.instance;
    final sortOptions = ['Name', 'HigherPrice', 'LowerPrice', 'Sale', 'Newest', 'Popularity'];

    controller.selectedSortOption.value = 'Name';

    return Scaffold(
      appBar: TAppBar(
        showBackArrow: true,
        title: Text('${'tSearchResultsFor'.tr} "$query"', style: Theme.of(context).textTheme.headlineSmall),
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
                selectedItem: controller.selectedSortOption.value,
                onChanged: (value) {
                  if (value != null) {
                    controller.applySortOption(value);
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
                  if (controller.searchResults.isEmpty) {
                    return Center(child: Text('tNoProductsFoundForQuery'.tr, textAlign: TextAlign.center));
                  }

                  return TGridLayout(
                    itemCount: controller.searchResults.length,
                    itemBuilder: (_, index) => TProductCardVertical(product: controller.searchResults[index]),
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