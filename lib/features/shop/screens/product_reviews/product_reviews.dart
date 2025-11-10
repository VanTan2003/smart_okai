import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/shop/models/product_model.dart';
import 'package:project_okai/features/shop/screens/product_reviews/widgets/rating_progress_indicator.dart';
import 'package:project_okai/features/shop/screens/product_reviews/widgets/user_review_card.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/product_cart/ratings/rating_indicator.dart';
import '../../../../data/repositories/reviews/reviews_repository.dart';
import '../../../../utils/constanst/sizes.dart';
import '../../models/review_model.dart';

class ProductReviewsScreen extends StatelessWidget {
  const ProductReviewsScreen({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final reviewRepository = Get.put(ProductReviewRepository());

    return Scaffold(
      appBar: TAppBar(title: Text('tReviewsandRatings'.tr), showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('tTextD'.tr, textAlign: TextAlign.justify),
              const SizedBox(height: TSizes.spaceBtwItems),

              TOverallProductRating(product: product),
              const SizedBox(height: TSizes.spaceBtwItems),
              TRatingBarIndicator(rating: product.ratingSummary.average),
              Text(
                '${product.ratingSummary.totalCount}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              FutureBuilder<List<ProductReviewModel>>(
                future: reviewRepository.getReviewsForProduct(product.id),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('${'tError:'.tr} ${snapshot.error}'));
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(child: Text('tNoCommentsYet'.tr));
                  }

                  final reviews = snapshot.data!;

                  final filteredReviews = reviews.where((review) {
                    final hasComment = review.getLocalizedComment().isNotEmpty;
                    final hasImages = review.images.isNotEmpty;
                    final hasVideo = review.videoUrls.isNotEmpty;
                    return hasComment || hasImages || hasVideo;
                  }).toList();
                  filteredReviews.sort((a, b) => b.timestamp.compareTo(a.timestamp));

                  if (filteredReviews.isEmpty) {
                    return Center(child: Text('tNoDetailedReviews'.tr));
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filteredReviews.length,
                    itemBuilder: (_, index) => UserReviewCard(review: filteredReviews[index]),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}