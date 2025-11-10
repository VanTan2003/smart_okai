import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Thêm import này để sử dụng Clipboard
import 'package:get/get.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:project_okai/utils/validators/validation.dart';

import '../../../../../utils/constanst/sizes.dart';
import '../../../controllers/user_controller.dart';

class ProfileFormScreen extends StatelessWidget {
  const ProfileFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller=UserController.instance;
    return Form(
      key: controller.updateUserProfileFormKey,
      child: Column(
        children: [
          /// -- User Id
          TextFormField(
            controller: controller.userId..text = controller.user.value.id,
            readOnly: true,
            decoration: InputDecoration(
              enabled: controller.userId.text.isEmpty ? true : false,
              label: Text('tUserId'.tr,style: Theme.of(context).textTheme.labelLarge,),
              prefixIcon: const Icon(LineAwesomeIcons.id_card),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                  vertical: 12.0, horizontal: 10.0),
              suffixIcon: IconButton(
                icon: const Icon(Icons.copy_rounded),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: controller.user.value.id));
                  Get.snackbar(
                    'tCoppy1'.tr,
                    'tCoppySub'.tr,
                    snackPosition: SnackPosition.BOTTOM,
                    margin: const EdgeInsets.all(15),
                    backgroundColor: Colors.black.withOpacity(0.7),
                    colorText: Colors.white,
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: TSizes.xl - 10),

          /// -- Full Name
          TextFormField(
            controller: controller.userName..text = controller.user.value.userName,
            validator: (value) => TValidator.validateUsername(value),
            decoration: InputDecoration(
              label: Text('tFullName'.tr,style: Theme.of(context).textTheme.labelLarge,),
              prefixIcon: const Icon(LineAwesomeIcons.user),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                  vertical: 12.0, horizontal: 10.0),
            ),
          ),
          const SizedBox(height: TSizes.xl - 10),

          /// -- Email
          TextFormField(
            controller: controller.email..text = controller.user.value.email,
            readOnly: true,
            decoration: InputDecoration(
              enabled: controller.email.text.isEmpty ? true : false,
              label: Text('tEmail'.tr,style: Theme.of(context).textTheme.labelLarge,),
              prefixIcon: const Icon(LineAwesomeIcons.envelope),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                  vertical: 12.0, horizontal: 10.0),
            ),
          ),
          const SizedBox(height: TSizes.xl - 10),

          /// -- Phone
          TextFormField(
            controller: controller.phoneNumber..text = controller.user.value.phoneNumber,
            validator: (value) => TValidator.validatePhoneNumber(value),
            decoration: InputDecoration(
              label: Text('tPhone'.tr,style: Theme.of(context).textTheme.labelLarge,),
              prefixIcon: const Icon(LineAwesomeIcons.phone_solid),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                  vertical: 12.0, horizontal: 10.0),
            ),
          ),
          const SizedBox(height: TSizes.xl),

          /// -- Form Submit Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => controller.updateUserProfile(),
              child: Text('tEditProfile'.tr),
            ),
          ),
          const SizedBox(height: TSizes.xl),
        ],
      ),
    );
  }
}