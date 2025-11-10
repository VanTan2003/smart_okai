import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/shop/controllers/cart_controller.dart';
import 'package:project_okai/features/shop/controllers/order_controller.dart';
import 'package:project_okai/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:project_okai/features/shop/screens/check_out/widgets/billing_address_section.dart';
import 'package:project_okai/features/shop/screens/check_out/widgets/billing_payment_section.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';
import 'package:project_okai/utils/popups/loader.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/custom_shapes/containers/rounded_container.dart';
import '../../../../utils/constanst/colors.dart';
import '../../../../utils/constanst/sizes.dart';
import '../../../../utils/helpers/pricing_calculator.dart';
import '../../../personalization/controllers/address_controller.dart';
import 'billing_amount_section.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    final orderController = OrderController.instance;
    final addressController = AddressController.instance;
    final dark = THelperFunctions.isDarkMode(context);


    return Scaffold(
      appBar: TAppBar(showBackArrow: true, title: Text('tOrderReview'.tr, style: Theme.of(context).textTheme.headlineSmall)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              Obx(
                    () => TCartItems(
                  items: cartController.selectedCartItems,
                  displayMode: TCartItemDisplayMode.orderReview,
                ),
              ),
              const SizedBox(height: TSizes.spaceBtwSections),

              TRoundedContainer(
                showBorder: true,
                padding: const EdgeInsets.all(TSizes.md),
                backgroundColor: dark ? TColors.black : TColors.white,
                child: const Column(
                  children: [
                    TBillingAmountSection(),

                    Divider(),

                    SizedBox(height: TSizes.spaceBtwItems),

                    TBillingPaymentSection(),

                    SizedBox(height: TSizes.spaceBtwItems),

                    TBillingAddressSection(),
                  ],
                ),
              )
            ],
          ),
        ),
      ),

      bottomNavigationBar: Obx(
            () {
          final subTotal = cartController.selectedCartPrice;
          final totalAmount = TPricingCalculator.calculateTotalPrice(subTotal, 'VN');

          return Padding(
            padding: const EdgeInsets.all(TSizes.defaultSpace),
            child: ElevatedButton(
              onPressed: () {
                if (subTotal <= 0) {
                  TLoaders.customToast(message: 'tEmptyCartMessage'.tr);
                  return;
                }

                if (addressController.selectedAddress.value.id.isEmpty) {
                  TLoaders.customToast(message: 'tSelectAddress'.tr);
                  return;
                }
                orderController.processOrder(totalAmount);
              },
              child: Text('${'tCheckoutButton'.tr} ${THelperFunctions.formatCurrency(totalAmount)}'),
            ),
          );
        },
      ),
    );
  }
}