import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/common/widgets/appbar/appbar.dart';
import 'package:project_okai/common/widgets/icons/t_circular_icon.dart';
import 'package:project_okai/common/widgets/layouts/gird_layout.dart';
import 'package:project_okai/common/widgets/product_cart/product_cards/product_card_vertical.dart';
import 'package:project_okai/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:project_okai/features/shop/controllers/favourites_controller.dart'; // <<< THAY ĐỔI 1: Import đúng controller
import 'package:project_okai/utils/constanst/sizes.dart';

import '../../../../common/widgets/loaders/animation_loaders.dart';
import '../../../../navigation_menu.dart';
import '../../../../utils/constanst/image_strings.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = FavouritesController.instance;

    return Scaffold(
      appBar: TAppBar(
        title: Text('tWishlist'.tr, style: Theme.of(context).textTheme.headlineMedium),
        acctions: [
          TCirculaIcon(icon: Iconsax.add, onPressed: (){
            final navigationController = Get.find<NavigationController>();
            navigationController.selectedIndex.value = 2;
            Get.back();
          }),
        ],
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Obx(() {
            if (controller.isLoading.value) {
              return TGridLayout(
                  itemCount: 4,
                  itemBuilder: (_, __) => const VerticalProductShimmer());
            }
            if (controller.favoriteProducts.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 100,),
                    Image.asset(
                      TImages.order,
                      width: 200,
                      height: 200,
                    ),
                    Text(
                      'Bạn chưa có sản phẩm yêu thích nào',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              );
            }
            return TGridLayout(
              itemCount: controller.favoriteProducts.length,
              itemBuilder: (_, index) => TProductCardVertical(
                  product: controller.favoriteProducts[index]),
            );
          }),
        ),
      ),
    );
  }
}