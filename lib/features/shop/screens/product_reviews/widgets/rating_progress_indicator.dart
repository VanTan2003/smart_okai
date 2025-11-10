import 'package:flutter/material.dart';
import 'package:project_okai/features/shop/models/product_model.dart';
import 'package:project_okai/features/shop/screens/product_reviews/widgets/progress_indicator_and_rating.dart';


class TOverallProductRating extends StatelessWidget {
  const TOverallProductRating({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final summary = product.ratingSummary;
    final totalCount = summary.totalCount > 0 ? summary.totalCount : 1;

    return Row(
      children: [
        Expanded(flex: 3, child: Text(summary.average.toStringAsFixed(1), style: Theme.of(context).textTheme.displayLarge)),
        Expanded(
          flex: 7,
          child: Column(
            children: [
              TRatingProgressIndicator(text: '5', value: (summary.distribution['5'] ?? 0) / totalCount),
              TRatingProgressIndicator(text: '4', value: (summary.distribution['4'] ?? 0) / totalCount),
              TRatingProgressIndicator(text: '3', value: (summary.distribution['3'] ?? 0) / totalCount),
              TRatingProgressIndicator(text: '2', value: (summary.distribution['2'] ?? 0) / totalCount),
              TRatingProgressIndicator(text: '1', value: (summary.distribution['1'] ?? 0) / totalCount),
            ],
          ),
        )
      ],
    );
  }
}