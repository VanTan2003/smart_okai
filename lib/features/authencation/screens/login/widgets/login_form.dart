import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../utils/constanst/sizes.dart';
import '../../../../../utils/validators/validation.dart';
import '../../../controllers/signin/login_controller.dart';
import '../../singup/singup.dart';

class TLoginForm extends StatelessWidget {
  const TLoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return AutofillGroup(
      child: Form(
        key: controller.loginFormKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: TSizes.spaceBtwSections),
          child: Column(
            children: [
              /// email
              TextFormField(
                validator: (value) => TValidator.validateEmail1(value),
                controller: controller.email,
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.email],
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Iconsax.direct_right),
                  labelText: 'tEmail'.tr,
                ),
              ),
              const SizedBox(height: TSizes.spaceBtwInputFields),

              /// password
              Obx(
                    () => TextFormField(
                  validator: (value) => TValidator.validatePassword1(value),
                  controller: controller.password,
                  obscureText: controller.hidePassword.value,
                  autofillHints: const [AutofillHints.password],
                  textInputAction: TextInputAction.done,
                  onEditingComplete: () => controller.emailAndPasswordSignIn(),
                  decoration: InputDecoration(
                    labelText: 'tPassword'.tr,
                    prefixIcon: const Icon(Iconsax.password_check),
                    suffixIcon: IconButton(
                        onPressed: () => controller.hidePassword.value = !controller.hidePassword.value,
                        icon: Icon(controller.hidePassword.value ? Iconsax.eye_slash : Iconsax.eye)),
                  ),
                ),
              ),
              const SizedBox(height: TSizes.spaceBtwInputFields / 2),

              const SizedBox(height: TSizes.spaceBtwSections),

              /// Sign in button
              SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => controller.emailAndPasswordSignIn(), child: Text('tLogin'.tr))),
              const SizedBox(height: TSizes.spaceBtwItems),

              /// Create account
              SizedBox(width: double.infinity, child: OutlinedButton(onPressed: () => Get.to(() => const SingupScreen()), child: Text('tSignup'.tr))),
            ],
          ),
        ),
      ),
    );
  }
}