// lib/features/shop/screens/messenger/widgets/chat_screen/message_bubbles/product_message_card.dart
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../../../../utils/constanst/colors.dart';
import '../../../../../../../utils/helpers/helper_functions.dart';
import '../../../../../models/chat_models.dart';

class ProductMessageCard extends StatelessWidget {
  final Product product;
  const ProductMessageCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = THelperFunctions.isDarkMode(context);
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      width: screenWidth * 0.75,
      constraints: const BoxConstraints(maxWidth: 320),
      decoration: BoxDecoration(
        color: isDark ? TColors.darkerGrey : TColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: CachedNetworkImage(
              imageUrl: product.image,
              height: 140,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(height: 1.3),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text(
                      NumberFormat.currency(locale: 'vi_VN', symbol: '₫').format(product.price),
                      style: theme.textTheme.titleLarge?.copyWith(color: TColors.error, fontWeight: FontWeight.bold),
                    ),
                    if (product.originalPrice != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        NumberFormat.currency(locale: 'vi_VN', symbol: '₫').format(product.originalPrice!),
                        style: theme.textTheme.bodyMedium?.copyWith(decoration: TextDecoration.lineThrough, color: TColors.darkGrey),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(onPressed: () {}, child: const Text('Xem sản phẩm')),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}