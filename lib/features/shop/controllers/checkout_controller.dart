import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/common/widgets/list_title/section_heading.dart';
import 'package:project_okai/features/shop/screens/check_out/widgets/payment_tile.dart';
import 'package:project_okai/utils/constanst/sizes.dart';

import '../../../utils/constanst/enums.dart';
import '../../../utils/constanst/image_strings.dart';
import '../models/paymet_model.dart';

class CheckoutController extends GetxController {
  static CheckoutController get instance => Get.find();

  final Rx<PaymentType> selectedPaymentType = PaymentType.cashOnDelivery.obs;

  final Rx<PaymentMethodModel> selectedPaymentMethod = PaymentMethodModel.empty().obs;
  @override
  void onInit() {
    selectedPaymentType.value = PaymentType.cashOnDelivery;
    super.onInit();
  }
  Future<dynamic> selectPaymentMethod(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (_) => SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(TSizes.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TSectionHeading(title: 'tSelectPaymentMethod'.tr, showActionButton: false),
              const SizedBox(height: TSizes.spaceBtwSections),
              ListTile(
                title: Text('tCashOnDelivery'.tr),
                leading: const Icon(Icons.money),
                onTap: () {
                  selectedPaymentType.value = PaymentType.cashOnDelivery;
                  Get.back();
                },
              ),
              const Divider(),

              ListTile(
                title: Text('tPaymentByCard'.tr),
                leading: const Icon(Icons.credit_card),
                onTap: () {
                  selectedPaymentType.value = PaymentType.card;
                  if (selectedPaymentMethod.value.name.isEmpty) {
                    selectedPaymentMethod.value = PaymentMethodModel(name: 'Paypal', image: TImages.paypal);
                  }
                },
              ),
              const SizedBox(height: TSizes.spaceBtwItems),

              Obx(
                    () => Visibility(
                  visible: selectedPaymentType.value == PaymentType.card,
                  child: Column(
                    children: [
                      TSectionHeading(title: 'tSelectPaymentMethod'.tr, showActionButton: false),
                      const SizedBox(height: TSizes.spaceBtwSections),
                      TPaymentTile(paymentMethod: PaymentMethodModel(name: 'Paypal', image: TImages.paypal)),
                      const SizedBox(height: TSizes.spaceBtwItems/2),
                      TPaymentTile(paymentMethod: PaymentMethodModel(name: 'Google Pay', image: TImages.googlePay)),
                      const SizedBox(height: TSizes.spaceBtwItems/2),
                      TPaymentTile(paymentMethod: PaymentMethodModel(name: 'Apple Pay', image: TImages.applePay)),
                      const SizedBox(height: TSizes.spaceBtwItems/2),
                      TPaymentTile(paymentMethod: PaymentMethodModel(name: 'VISA', image: TImages.visa)),
                      const SizedBox(height: TSizes.spaceBtwItems/2),
                      TPaymentTile(paymentMethod: PaymentMethodModel(name: 'Master Card', image: TImages.masterCard)),
                      const SizedBox(height: TSizes.spaceBtwItems/2),
                      TPaymentTile(paymentMethod: PaymentMethodModel(name: 'Paytm', image: TImages.paytm)),
                      const SizedBox(height: TSizes.spaceBtwItems/2),
                      TPaymentTile(paymentMethod: PaymentMethodModel(name: 'Paystack', image: TImages.paystack)),
                      const SizedBox(height: TSizes.spaceBtwItems/2),
                      TPaymentTile(paymentMethod: PaymentMethodModel(name: 'Credit Card', image: TImages.creditCard)),
                      const SizedBox(height: TSizes.spaceBtwItems/2),
                      const SizedBox(height: TSizes.spaceBtwSections),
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

