// lib/features/shop/screens/messenger/widgets/chat_screen/message_bubbles/offer_message_card.dart
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import '../../../../../../../utils/constanst/colors.dart';
import '../../../../../models/chat_models.dart';

class OfferMessageCard extends StatelessWidget {
  final Offer offer;
  const OfferMessageCard({super.key, required this.offer});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      width: screenWidth * 0.75,
      constraints: const BoxConstraints(maxWidth: 320),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [TColors.primary.withOpacity(0.1), TColors.primary.withOpacity(0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: TColors.primary.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: TColors.primary,
                radius: 20,
                child: Icon(Iconsax.tag, color: TColors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                'Đề xuất giá',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: TColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildPriceRow(
            "Giá gốc:",
            NumberFormat.currency(locale: 'vi_VN', symbol: '₫').format(offer.originalPrice),
            theme,
            false,
          ),
          const SizedBox(height: 12),
          _buildPriceRow(
            "Giá đề xuất:",
            NumberFormat.currency(locale: 'vi_VN', symbol: '₫').format(offer.offerPrice),
            theme,
            true,
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, ThemeData theme, bool isOffer) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: theme.textTheme.bodyLarge),
        Text(
          value,
          style: isOffer
              ? theme.textTheme.headlineSmall?.copyWith(color: TColors.error, fontWeight: FontWeight.bold)
              : theme.textTheme.bodyLarge?.copyWith(decoration: TextDecoration.lineThrough, color: TColors.darkGrey),
        ),
      ],
    );
  }
}