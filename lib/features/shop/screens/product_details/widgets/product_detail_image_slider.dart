import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/common/widgets/product_cart/favourite_icon/favourite_icon.dart';
import 'package:project_okai/features/shop/models/product_model.dart';

import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../common/widgets/custom_shapes/curved_edges/curved_edges_widget.dart';
import '../../../../../common/widgets/images/t_rounded_image.dart';
import '../../../../../utils/constanst/colors.dart';
import '../../../../../utils/constanst/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class ImageController extends GetxController {
  static ImageController get instance => Get.find();
  final RxString selectedProductImage = ''.obs;

  List<String> getAllProductImages(ProductModel product) {
    return product.images;
  }

  void setSelectedImage(String imageUrl) {
    selectedProductImage.value = imageUrl;
  }
}


class TProductImageSlider extends StatelessWidget {
  const TProductImageSlider({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    final controller = Get.put(ImageController());
    final images = controller.getAllProductImages(product);

    if (images.isNotEmpty) {
      controller.selectedProductImage.value = images[0];
    }

    return TCurvedEdgeWidget(
      child: Container(
        color: isDark ? TColors.darkerGrey : TColors.grey,
        child: Stack(
          children: [
            /// Main large Image (full width, vuông 1:1)
            LayoutBuilder(
              builder: (context, constraints) {
                return SizedBox(
                  width: double.infinity,
                  height: constraints.maxWidth, // Vuông (1:1)
                  child: Obx(() {
                    final imageUrl = controller.selectedProductImage.value;
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(TSizes.productImageRadius), // nếu muốn bo góc
                      child: CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover, // fill hết khung
                        width: double.infinity,
                        height: double.infinity,
                        progressIndicatorBuilder: (_, __, downloadProgress) =>
                            Center(
                              child: CircularProgressIndicator(
                                value: downloadProgress.progress,
                                color: TColors.primary,
                              ),
                            ),
                        errorWidget: (context, url, error) =>
                        const Icon(Icons.error, size: 40, color: Colors.red),
                      ),
                    );
                  }),
                );
              },
            ),

            /// Image slider
            Positioned(
              right: 0,
              bottom: 30,
              left: TSizes.defaultSpace,
              child: SizedBox(
                height: 80,
                child: ListView.separated(
                  separatorBuilder: (_, __) => const SizedBox(width: TSizes.spaceBtwItems),
                  itemCount: images.length,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemBuilder: (_, index) {
                    final imageUrl = images[index];
                    return Obx(() {
                      final isSelected = controller.selectedProductImage.value == imageUrl;
                      return TRoundedImage(
                        width: 80,
                        isNetworkImage: true,
                        backgroundColor: isDark ? TColors.white : TColors.lightGrey,
                        onPressed: () => controller.setSelectedImage(imageUrl),
                        border: Border.all(color: isSelected ? TColors.primary : Colors.transparent, width: 2),
                        padding: const EdgeInsets.all(TSizes.sm),
                        imageUrl: imageUrl,
                      );
                    });
                  },
                ),
              ),
            ),

            /// Appbar Icon
            TAppBar(
              showBackArrow: true,
              acctions: [TFavouriteIcon(productId: product.id,)],
            ),
          ],
        ),
      ),
    );
  }
}