import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/common/widgets/appbar/appbar.dart';
import 'package:project_okai/features/personalization/controllers/user_controller.dart';
import 'package:project_okai/utils/constanst/sizes.dart';
import 'package:project_okai/utils/validators/validation.dart';

class ChangePhoneNumberScreen extends StatelessWidget {
  const ChangePhoneNumberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    controller.changePhoneNumber.text = controller.user.value.phoneNumber;

    return Scaffold(
      appBar: TAppBar(
        showBackArrow: true,
        title: Text('tChangePhoneTitle'.tr, style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          children: [
            // Heading
            Text(
              'tChangePhoneSubTitle'.tr,
              style: Theme.of(context).textTheme.labelMedium,
            ),
            const SizedBox(height: TSizes.spaceBtwSections),

            // Form
            Form(
              key: controller.changePhoneNumberFormKey,
              child: TextFormField(
                controller: controller.changePhoneNumber,
                validator: (value)=> TValidator.validatePhoneNumber(value),
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'tPhoneNumber'.tr,
                  prefixIcon: const Icon(Iconsax.call),
                ),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwSections),

            // Nút Lưu
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => controller.updatePhoneNumber(),
                child: Text('tSave'.tr),
              ),
            ),
          ],
        ),
      ),
    );
  }
}