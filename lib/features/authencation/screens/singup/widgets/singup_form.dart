import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/features/authencation/screens/singup/widgets/singup_termsandconditionscheckbox.dart';

import '../../../../../utils/constanst/sizes.dart';
import '../../../../../utils/validators/validation.dart';
import '../../../controllers/signup/singup_controller.dart';

class TSingupForm extends StatelessWidget {
  const TSingupForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignupController());
    return AutofillGroup(
      child: Form(
        key: controller.signupFormKey,
        child: Column(
          children: [
            const SizedBox(height: TSizes.spaceBtwInputFields),

            /// Username
            TextFormField(
              validator: (value) => TValidator.validateUsername(value),
              controller: controller.username,
              autofillHints: const [AutofillHints.name],
              decoration: InputDecoration(
                labelText: 'tUserName'.tr,
                prefixIcon: const Icon(Iconsax.user_edit),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwSections / 2),

            /// Email
            TextFormField(
              validator: (value) => TValidator.validateEmail(value),
              controller: controller.email,
              autofillHints: const [AutofillHints.newUsername],
              decoration: InputDecoration(
                labelText: 'tEmail'.tr,
                prefixIcon: const Icon(Iconsax.direct),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwSections / 2),

            /// Phone
            TextFormField(
              validator: (value) => TValidator.validatePhoneNumber(value),
              controller: controller.phonenumber,
              autofillHints: const [AutofillHints.telephoneNumber],
              decoration: InputDecoration(
                labelText: 'tPhoneNumber'.tr,
                prefixIcon: const Icon(Iconsax.call),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwSections / 2),

            /// Password
            Obx(
                  () => TextFormField(
                validator: (value) => TValidator.validatePassword(value),
                controller: controller.password,
                obscureText: controller.hidePassword.value,
                autofillHints: const [AutofillHints.newPassword],
                decoration: InputDecoration(
                  labelText: 'tPassword'.tr,
                  prefixIcon: const Icon(Iconsax.password_check),
                  suffixIcon: IconButton(
                    onPressed: () => controller.hidePassword.value = !controller.hidePassword.value,
                    icon: Icon(controller.hidePassword.value ? Iconsax.eye_slash : Iconsax.eye),
                  ),
                ),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwSections),

            /// Terms & Conditions Checkbox
            const TTermsAndConditionCheckBox(),
            const SizedBox(height: TSizes.spaceBtwSections / 2),

            /// Signup Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => controller.signup(),
                child: Text('tSignup'.tr),
              ),
            ),
          ],
        ),
      ),
    );
  }
}