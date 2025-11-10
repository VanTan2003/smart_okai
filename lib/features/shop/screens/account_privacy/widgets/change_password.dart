import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../utils/constanst/sizes.dart';
import '../../../../../utils/validators/validation.dart';
import '../../../../personalization/controllers/user_controller.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    final bool userHasPassword = controller.hasPassword.value;

    return Scaffold(
      appBar: TAppBar(
        showBackArrow: true,
        title: Text(
            userHasPassword ? 'tChangePasswordScreenTitle'.tr : 'tCreatePasswordScreenTitle'.tr,
            style: Theme.of(context).textTheme.headlineSmall
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Form(
            key: controller.changePasswordFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (userHasPassword)
                  Obx(
                        () => TextFormField(
                      controller: controller.oldPassword,
                      validator: TValidator.validatePassword,
                      obscureText: controller.hideOldPassword.value,
                      decoration: InputDecoration(
                        labelText: 'tOldPassword'.tr,
                        prefixIcon: const Icon(Iconsax.lock),
                        suffixIcon: IconButton(
                          onPressed: () => controller.hideOldPassword.value = !controller.hideOldPassword.value,
                          icon: Icon(controller.hideOldPassword.value ? Iconsax.eye_slash : Iconsax.eye),
                        ),
                      ),
                    ),
                  ),
                if (userHasPassword) const SizedBox(height: TSizes.spaceBtwInputFields),

                Obx(
                      () => TextFormField(
                    controller: controller.newPassword,
                    validator: TValidator.validatePassword,
                    obscureText: controller.hideNewPassword.value,
                    decoration: InputDecoration(
                      labelText: userHasPassword ? 'tNewPassword'.tr : 'tPassword'.tr,
                      prefixIcon: const Icon(Iconsax.password_check),
                      suffixIcon: IconButton(
                        onPressed: () => controller.hideNewPassword.value = !controller.hideNewPassword.value,
                        icon: Icon(controller.hideNewPassword.value ? Iconsax.eye_slash : Iconsax.eye),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: TSizes.spaceBtwInputFields),

                Obx(
                      () => TextFormField(
                    controller: controller.confirmPassword,
                    validator: TValidator.validatePassword,
                    obscureText: controller.hideConfirmPassword.value,
                    decoration: InputDecoration(
                      labelText: userHasPassword ? 'tConfirmNewPassword'.tr : 'tConfirmPassword'.tr,
                      prefixIcon: const Icon(Iconsax.password_check),
                      suffixIcon: IconButton(
                        onPressed: () => controller.hideConfirmPassword.value = !controller.hideConfirmPassword.value,
                        icon: Icon(controller.hideConfirmPassword.value ? Iconsax.eye_slash : Iconsax.eye),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: TSizes.spaceBtwSections),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => userHasPassword ? controller.changePassword() : controller.createPassword(),
                    child: Text('tSave'.tr),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}