import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../../../../utils/constanst/colors.dart';
import '../../../../../../../utils/helpers/helper_functions.dart';
import '../../../../../models/chat_models.dart';

class VoucherMessageCard extends StatelessWidget {
  final Voucher voucher;
  const VoucherMessageCard({super.key, required this.voucher});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = THelperFunctions.isDarkMode(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final expiryDate = DateFormat('dd/MM/yyyy').format(voucher.validUntil);
    const shopeeOrange = Color(0xFFEE4D2D);
    const shopeeLightOrange = Color(0xFFFDECDD);

    return Container(
      width: screenWidth * 0.8,
      constraints: const BoxConstraints(maxWidth: 360),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Left Section
              Container(
                width: 100,
                color: shopeeOrange,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('🎁', style: TextStyle(fontSize: 30)),
                    const SizedBox(height: 8),
                    Text(
                      'VOUCHER',
                      style: theme.textTheme.labelMedium?.copyWith(color: TColors.white, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              // Right Section
              Expanded(
                child: Container(
                  color: isDark ? TColors.darkContainer : shopeeLightOrange,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        voucher.title,
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: shopeeOrange),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Giảm tối đa ${NumberFormat.currency(locale: 'vi_VN', symbol: '₫').format(voucher.discount)} cho đơn từ 1tr',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Hết hạn: $expiryDate',
                        style: theme.textTheme.bodySmall
                      ),
                      const SizedBox(height: 20,),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: shopeeOrange,
                          foregroundColor: TColors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          textStyle: theme.textTheme.labelLarge,
                        ),
                        child: const Text('Lưu ngay'),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}