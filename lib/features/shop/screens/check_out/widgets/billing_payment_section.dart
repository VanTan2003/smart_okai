import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../utils/constanst/enums.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:project_okai/common/widgets/texts/section_heading.dart';
import 'package:project_okai/features/shop/controllers/checkout_controller.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/utils/constanst/sizes.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

class TBillingPaymentSection extends StatelessWidget {
  const TBillingPaymentSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CheckoutController.instance;
    return Column(
      children: [
        TSectionHeading(
          title: 'tPaymentMethod'.tr,
          buttonTitle: 'tChange'.tr,
          showActionButton: true,
          onPressed: () => controller.selectPaymentMethod(context),
        ),
        const SizedBox(height: TSizes.spaceBtwItems / 2),
        Obx(
              () {
            if (controller.selectedPaymentType.value == PaymentType.cashOnDelivery) {
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Iconsax.wallet_money, color: TColors.primary, size: 30),
                title: Text('tCashOnDelivery'.tr, style: Theme.of(context).textTheme.bodyLarge),
              );
            }
            else {
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: TRoundedContainer(
                  width: 60,
                  height: 35,
                  backgroundColor: THelperFunctions.isDarkMode(context) ? TColors.light : TColors.white,
                  padding: const EdgeInsets.all(TSizes.sm),
                  child: Image(image: AssetImage(controller.selectedPaymentMethod.value.image), fit: BoxFit.contain),
                ),
                title: Text(controller.selectedPaymentMethod.value.name, style: Theme.of(context).textTheme.bodyLarge),
              );
            }
          },
        ),
      ],
    );
  }
}