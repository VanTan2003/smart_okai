import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/shop/models/product_model.dart';
import 'package:project_okai/features/shop/screens/product_details/widgets/bottom_add_to_cart_widget.dart';
import 'package:project_okai/features/shop/screens/product_details/widgets/product_detail_image_slider.dart';
import 'package:project_okai/features/shop/screens/product_details/widgets/product_meta_data.dart';
import 'package:project_okai/features/shop/screens/product_details/widgets/rating_share_widget.dart';
import 'package:readmore/readmore.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../common/widgets/list_title/section_heading.dart';
import '../../../../utils/constanst/sizes.dart';
import '../product_reviews/product_reviews.dart';

class ProductDetail extends StatelessWidget {
  final ProductModel product;
  const ProductDetail({super.key, required this.product, });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: TBottomAddToCart(
        product: product,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ///Product Image Slider
            TProductImageSlider(product: product),

            ///Product Detail
            Padding(
              padding: const EdgeInsets.only(
                  right: TSizes.defaultSpace,
                  left: TSizes.defaultSpace,
                  bottom: TSizes.defaultSpace),
              child: Column(
                children: [
                  ///Rating and share button
                  TRatingAndShare(product: product),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  /// - Price, Title, Stock, & Brand
                  TProductMetaData(product: product),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  ///Description
                  TSectionHeading(
                    title: 'tDescription'.tr,
                    showActionButton: false,
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  ReadMoreText(
                    product.getLocalizedDescription(),
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: 'tShowmore'.tr,
                    trimExpandedText: 'tLess'.tr,
                    moreStyle: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w800),
                    lessStyle: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w800),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  if (product.specifications.isNotEmpty)
                    _buildSpecificationsSection(context, product),

                  if (product.getLocalizedNotes().isNotEmpty)
                    _buildNotesSection(context, product),

                  const SizedBox(height: TSizes.spaceBtwSections),
                  ///Reviews
                  const Divider(),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TSectionHeading(
                        title: '${'tReviews'.tr} (${product.ratingSummary.totalCount})',
                        showActionButton: false,
                      ),
                      IconButton(
                          icon: const Icon(Iconsax.arrow_right_3),
                          onPressed: () =>
                              Get.to(() => ProductReviewsScreen(product: product,)))
                    ],
                  ),
                  const SizedBox(height: TSizes.spaceBtwSections),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
Widget _buildSpecificationsSection(BuildContext context, ProductModel product) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: TSizes.spaceBtwSections / 1.5),
      Text(
        'Specifications'.tr,
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const SizedBox(height: TSizes.spaceBtwItems / 2),
      ListView.separated(
        padding: const EdgeInsets.only(top: 10),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: product.specifications.length,
        separatorBuilder: (_, __) => const Divider(color: Colors.transparent, height: TSizes.spaceBtwItems / 2),
        itemBuilder: (context, index) {
          final spec = product.specifications[index];

          final specNameMap = spec['name'] as Map<String, dynamic>? ?? {};
          final specName = specNameMap[Get.locale?.languageCode] ?? specNameMap['en'] ?? 'N/A';

          final specValueData = spec['value'];
          String specValueDisplay;

          if (specValueData is Map) {
            final specValueMap = specValueData as Map<String, dynamic>;
            specValueDisplay = specValueMap[Get.locale?.languageCode] ?? specValueMap['en'] ?? 'N/A';
          } else if (specValueData is String) {
            specValueDisplay = specValueData;
          } else {
            specValueDisplay = 'N/A';
          }

          return Row(
            children: [
              Expanded(
                flex: 2,
                child: Text(specName, style: Theme.of(context).textTheme.bodySmall),
              ),
              Expanded(
                flex: 3,
                child: Text(specValueDisplay, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
              ),
            ],
          );
        },
      ),
      const SizedBox(height: TSizes.spaceBtwSections),
    ],
  );
}
Widget _buildNotesSection(BuildContext context, ProductModel product) {
  return Padding(
    padding: const EdgeInsets.only(top: TSizes.spaceBtwItems, bottom: TSizes.spaceBtwSections),
    child: Text(
      product.getLocalizedNotes(),
      style: Theme.of(context).textTheme.labelSmall,
      textAlign: TextAlign.justify,
    ),
  );
}
