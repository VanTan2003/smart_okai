import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/common/widgets/appbar/appbar.dart';
import 'package:project_okai/features/personalization/controllers/user_controller.dart';
import 'package:project_okai/utils/constanst/sizes.dart';
import 'package:project_okai/utils/validators/validation.dart';


class ChangeNameScreen extends StatelessWidget {
  const ChangeNameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    controller.changeName.text = controller.user.value.userName;

    return Scaffold(
      appBar: TAppBar(
        showBackArrow: true,
        title: Text('tChangeNameTitle'.tr, style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          children: [
            Form(
              key: controller.changeUsernameFormKey,
              child: TextFormField(
                controller: controller.changeName,
                validator: (value) => TValidator.validateUsername(value),
                expands: false,
                decoration: InputDecoration(
                  labelText: 'tUsernameTitle'.tr,
                  prefixIcon: const Icon(Iconsax.user),
                ),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwSections),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => controller.updateUserName(),
                child: Text('tSave'.tr),
              ),
            )
          ],
        ),
      ),
    );
  }
}