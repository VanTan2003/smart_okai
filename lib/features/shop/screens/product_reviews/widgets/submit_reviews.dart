import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/common/widgets/appbar/appbar.dart';
import 'package:project_okai/features/shop/models/cart_item_model.dart';
import 'package:project_okai/utils/constanst/sizes.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

import '../../../../../utils/constanst/colors.dart';
import '../../../controllers/reviews_controller.dart';
import '../../../controllers/submit_reviews_controller.dart';


class SubmitReviewScreen extends GetView<SubmitReviewScreenController> {
  const SubmitReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SubmitReviewScreenController());

    return Scaffold(
      appBar: TAppBar(
        title: Text('tReviewProductTitle'.tr),
        showBackArrow: true,
      ),
      body: Obx(
            () => controller.itemsToReview.isEmpty
            ? Center(child: Text('tNoReviewsPending'.tr))
            : SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(TSizes.defaultSpace),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.itemsToReview.length,
              separatorBuilder: (_, __) => const SizedBox(height: TSizes.spaceBtwSections),
              itemBuilder: (_, index) {
                final item = controller.itemsToReview[index];
                return ReviewForm(item: item);
              },
            ),
          ),
        ),
      ),
    );
  }
}

// file: lib/features/shop/screens/product_reviews/widgets/submit_reviews.dart

class ReviewForm extends StatelessWidget {
  const ReviewForm({super.key, required this.item});

  final CartItemModel item;

  @override
  Widget build(BuildContext context) {
    final screenController = SubmitReviewScreenController.instance;
    final reviewController = Get.put(ProductReviewController(), tag: item.productId);
    final isDark = THelperFunctions.isDarkMode(context);
    // Lấy chiều rộng màn hình để sử dụng trực tiếp
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.all(TSizes.md),
      decoration: BoxDecoration(
        border: Border.all(color: TColors.grey),
        borderRadius: BorderRadius.circular(TSizes.cardRadiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: TSizes.sm, vertical: TSizes.sm),
            decoration: BoxDecoration(
              color: isDark ? TColors.darkerGrey : TColors.lightContainer,
              borderRadius: BorderRadius.circular(TSizes.cardRadiusMd),
            ),
            child: Row(
              children: [
                Container(
                  width: screenWidth * 0.15,
                  height: screenWidth * 0.15,
                  decoration: BoxDecoration(
                    color: isDark ? TColors.darkerGrey : TColors.grey,
                    borderRadius: BorderRadius.circular(TSizes.cardRadiusSm),
                    image: DecorationImage(
                      image: NetworkImage(item.image ?? ''),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: TSizes.spaceBtwItems),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.getLocalizedName(),
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: screenWidth < 375 ? 13 : 15,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: TSizes.spaceBtwItems),
                      Row(
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              THelperFunctions.formatCurrency(item.price),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                color: TColors.error,
                                fontSize: screenWidth < 375 ? 13 : 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: TSizes.spaceBtwSections),
          Row(
            children: [
              Expanded(
                child: Text(
                  'tProductQuality'.tr,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontSize: screenWidth < 375 ? 14 : 16,
                  ),
                ),
              ),
              Obx(
                    () => RatingBar.builder(
                  initialRating: reviewController.rating.value,
                  minRating: 1,
                  direction: Axis.horizontal,
                  itemSize: 25,
                  itemBuilder: (context, _) => const Icon(Iconsax.star1, color: Colors.amber),
                  onRatingUpdate: (rating) => reviewController.setRating(rating),
                ),
              ),
            ],
          ),
          const SizedBox(height: TSizes.spaceBtwSections),

          TextFormField(
            controller: reviewController.reviewComment,
            maxLines: 2,
            decoration: InputDecoration(
              hintText: 'tShareYourThoughts'.tr,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: TSizes.spaceBtwSections),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        vertical: TSizes.sm + 7.5, horizontal: TSizes.sm - 2),
                  ),
                  onPressed: () => reviewController.pickMedia(context),
                  icon: const Icon(Iconsax.camera),
                  label: Text(
                    'tAddMedia'.tr,
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontSize: screenWidth < 375 ? 12 : 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: TSizes.spaceBtwItems),
              Expanded(
                child: Obx(
                      () => ElevatedButton(
                    onPressed: reviewController.isLoading.value
                        ? null
                        : () {
                      final arguments = Get.arguments as Map<String, dynamic>;
                      final String orderId = arguments['orderId'];
                      reviewController.submitReview(
                        item.productId.trim(),
                        orderId,
                        item: item,
                        onSuccess: screenController.onReviewSubmitted,
                      );
                    },
                    child: reviewController.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text('tSubmit'.tr, style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontSize: screenWidth < 375 ? 12 : 14,
                    ),),
                  ),
                ),
              )
            ],
          ),
          const SizedBox(height: TSizes.spaceBtwItems),
          Obx(() {
            final mediaWidgets = <Widget>[];

            // Ảnh
            mediaWidgets.addAll(List.generate(
              reviewController.images.length,
                  (index) => Stack(
                children: [
                  Image.file(
                    File(reviewController.images[index].path),
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () => reviewController.removeImage(index),
                      child: const CircleAvatar(
                        backgroundColor: Colors.red,
                        radius: 12,
                        child: Icon(Icons.close, color: Colors.white, size: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ));

            // Video (nhiều video)
            mediaWidgets.addAll(List.generate(
              reviewController.videos.length,
                  (index) {
                    final videoUrl = reviewController.videos[index]; // String Cloudinary URL
                    final thumbUrl = videoUrl
                        .replaceFirst('/upload/', '/upload/so_1/')
                        .replaceAll('.mp4', '.jpg');

                    return Stack(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.black12,
                            image: DecorationImage(
                              image: NetworkImage(thumbUrl),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: const Icon(Icons.play_circle_fill,
                              color: Colors.white, size: 28),
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: () => reviewController.removeVideo(index),
                            child: const CircleAvatar(
                              backgroundColor: Colors.red,
                              radius: 12,
                              child: Icon(Icons.close, color: Colors.white, size: 16),
                            ),
                          ),
                        ),
                      ],
                    );
              },
            ));

            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: mediaWidgets,
            );
          }),
        ],
      ),
    );
  }
}
