import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../common/widgets/custom_shapes/containers/rounded_container.dart';
import '../../../../../utils/constanst/colors.dart';
import '../../../../../utils/constanst/image_strings.dart';
import '../../../../../utils/constanst/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../../controllers/order_controller.dart';
import '../order_details_list.dart';


class TOrderListItems extends StatelessWidget {
  const TOrderListItems({super.key});

  double getResponsiveFontSize(BuildContext context, double baseSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < 360) return baseSize * 0.8;
    if (screenWidth < 600) return baseSize;
    return baseSize * 1.1;
  }

  String formatCurrency(double value) {
    final formatter = NumberFormat("#,##0", "vi_VN");
    return "${formatter.format(value)}đ";
  }

  @override
  Widget build(BuildContext context) {
    final controller = OrderController.instance;
    return Obx(() {
      if (controller.userOrders.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 100,),
              Image.asset(
                TImages.order,
                width: 200,
                height: 200,
              ),
              Text(
                'Bạn chưa có đơn hàng nào',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        );
      }

      if (controller.filteredOrders.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 100,),
              Image.asset(
                TImages.order,
                width: 200,
                height: 200,
              ),
              Text(
                'Bạn chưa có đơn hàng nào',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        );
      }

      final orders = controller.filteredOrders;
      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: orders.length,
        separatorBuilder: (_, index) => const SizedBox(height: TSizes.spaceBtwSections - 4),
        itemBuilder: (_, index) {
          final order = orders[index];
          final isExpanded = false.obs;

          return GestureDetector(
            onTap: () => Get.to(() => OrderDetailsScreen(order: order)),
            child: TRoundedContainer(
              padding: const EdgeInsets.all(TSizes.md),
              showBorder: true,
              backgroundColor: THelperFunctions.isDarkMode(context)
                  ? TColors.dark
                  : TColors.light,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        order.orderStatusText,
                        style: Theme.of(context).textTheme.bodyLarge!.apply(
                          color: Colors.deepOrange,
                          fontWeightDelta: 2,
                        ),
                      ),
                      Text(
                        order.formattedOrderDate,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const Divider(),
                  Obx(() {
                    final productsToShow =
                    isExpanded.value ? order.items : [order.items.first];
                    return Column(
                      children: productsToShow.map((item) {
                        final totalPrice = item.price * item.quantity;
                        final screenWidth =
                            MediaQuery.of(context).size.width;

                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color:  THelperFunctions.isDarkMode(context) ? TColors.darkerGrey : TColors.grey,
                            ),
                            borderRadius: BorderRadius.circular(TSizes.cardRadiusLg),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                width: screenWidth * 0.15,
                                height: screenWidth * 0.15,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                      TSizes.cardRadiusSm),
                                  color: TColors.grey,
                                  image: item.image != null
                                      ? DecorationImage(
                                    image: NetworkImage(item.image!),
                                    fit: BoxFit.cover,
                                  )
                                      : null,
                                ),
                                child: item.image == null
                                    ? const Icon(Icons.image, size: 40)
                                    : null,
                              ),
                              const SizedBox(width: TSizes.spaceBtwItems),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.getLocalizedName(),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium!
                                          .copyWith(
                                        fontSize: getResponsiveFontSize(
                                            context, 14),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(height: TSizes.sm + 3),
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "x${item.quantity}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelSmall,
                                        ),
                                        Text(
                                          formatCurrency(totalPrice),
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium!
                                              .copyWith(color: TColors.error),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    );
                  }),
                  if (order.items.length > 1)
                    Center(
                      child: Obx(
                            () => TextButton(
                          onPressed: () =>
                          isExpanded.value = !isExpanded.value,
                          child: Text(
                            isExpanded.value
                                ? 'tCollapse'.tr
                                : 'tShowMore'.trParams({
                              'count':
                              (order.items.length - 1).toString()
                            }),
                            style: const TextStyle(
                                color: TColors.primary,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                  const Divider(),
                  Align(
                    alignment: Alignment.centerRight,
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'tTotalAmount'.tr,
                            style: Theme.of(context).textTheme.titleMedium!.apply(
                              fontWeightDelta: 1,
                            ),
                          ),
                          TextSpan(
                            text: formatCurrency(order.totalAmount),
                            style: Theme.of(context).textTheme.titleMedium!.apply(
                              fontWeightDelta: 1,
                              color: TColors.error,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}