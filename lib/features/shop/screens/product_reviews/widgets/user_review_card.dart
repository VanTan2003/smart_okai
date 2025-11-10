import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/common/widgets/images/t_rounded_image.dart';
import 'package:project_okai/features/shop/models/review_model.dart';
import 'package:readmore/readmore.dart';

import '../../../../../common/widgets/custom_shapes/containers/rounded_container.dart';
import '../../../../../common/widgets/product_cart/ratings/rating_indicator.dart';
import '../../../../../utils/constanst/colors.dart';
import '../../../../../utils/constanst/image_strings.dart';
import '../../../../../utils/constanst/sizes.dart';
import '../../../../../utils/constanst/t_video_player.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class UserReviewCard extends StatelessWidget {
  const UserReviewCard({super.key, required this.review});

  final ProductReviewModel review;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: review.userProfileImage.isNotEmpty
                      ? NetworkImage(review.userProfileImage)
                      : const AssetImage(TImages.user) as ImageProvider,
                ),
                const SizedBox(width: TSizes.spaceBtwItems),
                Text(review.userName,
                    style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems),

        /// Rating and Date
        Row(
          children: [
            TRatingBarIndicator(rating: review.rating),
            const SizedBox(width: TSizes.spaceBtwItems),
            Text(THelperFunctions.getFormattedDate(review.timestamp.toDate()),
                style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems),

        /// Review Comment
        ReadMoreText(
            review.getLocalizedComment(),
            trimLines: 3,
            trimMode: TrimMode.Line,
            trimCollapsedText: 'tShowmore'.tr,
            trimExpandedText: 'tLess'.tr,
            moreStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: TColors.primary),
            lessStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: TColors.primary),
            textAlign: TextAlign.justify,
          ),

        if (review.images.isNotEmpty || review.videoUrls.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: TSizes.spaceBtwItems),
            child: Wrap(
              spacing: TSizes.sm,
              runSpacing: TSizes.sm,
              children: [
                /// Images
                ...review.images.map(
                      (imageUrl) => GestureDetector(
                    onTap: () {
                      Get.dialog(
                        Dialog(
                          child: Image.network(imageUrl, fit: BoxFit.contain),
                        ),
                      );
                    },
                    child: TRoundedImage(
                      imageUrl: imageUrl,
                      isNetworkImage: true,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                      borderRadius: TSizes.sm,
                    ),
                  ),
                ),

                /// Videos
                ...review.videoUrls.map((videoUrl) {
                  final thumbnailUrl = videoUrl
                      .replaceFirst('/upload/', '/upload/so_0/')
                      .replaceAll('.mp4', '.jpg');

                  return GestureDetector(
                    onTap: () {
                      Get.dialog(
                        Dialog(
                          insetPadding: const EdgeInsets.all(12),
                          child: AspectRatio(
                            aspectRatio: 16 / 9,
                            child: TVideoPlayer(videoUrl: videoUrl),
                          ),
                        ),
                      );
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(TSizes.sm),
                          child: Image.network(
                            thumbnailUrl,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 80,
                                height: 80,
                                color: Colors.grey.shade300,
                                child: const Icon(Icons.videocam_off, color: Colors.white),
                              );
                            },
                          ),
                        ),
                        const Icon(
                          Icons.play_circle_fill,
                          color: Colors.white70,
                          size: 40,
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),

        const SizedBox(height: TSizes.spaceBtwItems),

        /// Company Review
        TRoundedContainer(
          backgroundColor: dark ? TColors.darkerGrey : TColors.grey,
          child: Padding(
            padding: const EdgeInsets.all(TSizes.md),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Okai',
                        style: Theme.of(context).textTheme.titleMedium),
                    Text('02 Nov, 2025',
                        style: Theme.of(context).textTheme.bodyMedium)
                  ],
                ),
                const SizedBox(height: TSizes.spaceBtwItems),
                ReadMoreText(
                  'ttDescriptionS'.tr,
                  trimLines: 2,
                  trimMode: TrimMode.Line,
                  trimCollapsedText: 'tShowmore'.tr,
                  trimExpandedText: 'tLess'.tr,
                  moreStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: TColors.primary),
                  lessStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: TColors.primary),
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),
      ],
    );
  }
}