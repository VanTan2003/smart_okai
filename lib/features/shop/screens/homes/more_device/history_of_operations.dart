import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../utils/constanst/colors.dart';
import '../../../../../utils/constanst/sizes.dart';

class HistoryOfOperations extends StatelessWidget {
  const HistoryOfOperations({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final Map<String, List<Map<String, dynamic>>> groupedOperations = {
      "Hôm nay - 12/09/2025": [
        {
          'icon': Iconsax.play,
          'title': 'Run Device',
          'subtitle': 'Thiết bị đã được kích hoạt thành công.',
          'time': '10:45',
        },
      ],
      "Hôm qua - 11/09/2025": [
        {
          'icon': Iconsax.refresh,
          'title': 'Update Firmware',
          'subtitle': 'Đã cập nhật lên phiên bản v1.2.3.',
          'time': '09:30',
        },
      ],
      "Ngày 10/09/2025": [
        {
          'icon': Iconsax.trash,
          'title': 'Delete Data',
          'subtitle': 'Dữ liệu log cũ đã bị xoá.',
          'time': '18:15',
        },
        {
          'icon': Iconsax.share,
          'title': 'Share Device',
          'subtitle': 'Chia sẻ thiết bị cho "user@example.com".',
          'time': '11:00',
        },
      ],
    };

    final dates = groupedOperations.keys.toList();

    return Scaffold(
      appBar: TAppBar(
        title: Text("Lịch sử thao tác", style: textTheme.headlineSmall),
        showBackArrow: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        itemCount: dates.length,
        itemBuilder: (context, index) {
          final date = dates[index];
          final operations = groupedOperations[date]!;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16.0, bottom: TSizes.spaceBtwItems),
                child: Text(date, style: textTheme.titleLarge),
              ),
              ...operations.asMap().entries.map((entry) {
                int opIndex = entry.key;
                Map<String, dynamic> operation = entry.value;
                return _buildTimelineTile(
                  context,
                  operation: operation,
                  isFirst: opIndex == 0,
                  isLast: opIndex == operations.length - 1,
                );
              }).toList(),
              const SizedBox(height: TSizes.spaceBtwSections),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTimelineTile(BuildContext context, {
    required Map<String, dynamic> operation,
    bool isFirst = false,
    bool isLast = false,
  }) {
    final textTheme = Theme.of(context).textTheme;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 50,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Container(
                    width: 2,
                    color: isFirst ? Colors.transparent : TColors.grey,
                  ),
                ),
                // Icon
                CircleAvatar(
                  backgroundColor: TColors.primary.withOpacity(0.1),
                  child: Icon(operation['icon'], color: TColors.primary, size: TSizes.iconMd),
                ),

                Expanded(
                  child: Container(
                    width: 2,
                    color: isLast ? Colors.transparent : TColors.grey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: TSizes.spaceBtwItems),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: TSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(operation['title'], style: textTheme.titleMedium),
                      Text(operation['time'], style: textTheme.labelMedium),
                    ],
                  ),
                  const SizedBox(height: TSizes.xs),
                  Text(operation['subtitle'], style: textTheme.bodyMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}