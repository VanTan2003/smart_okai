import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/constanst/colors.dart';
import '../../../../../utils/constanst/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../../controllers/signup/singup_controller.dart';


class TTermsAndConditionCheckBox extends StatelessWidget {
  const TTermsAndConditionCheckBox({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark=THelperFunctions.isDarkMode(context);
    final controller=SignupController.instance;
    return Row(
      children: [
        SizedBox( width:24, height:24,child: Obx( ()=> Checkbox(value: controller.privacyPolicy.value, onChanged: (value) => controller.privacyPolicy.value=!controller.privacyPolicy.value))),
        const SizedBox(width: TSizes.spaceBtwItems,),
        // Bọc Text.rich bằng Expanded để nó tự động xuống dòng
        Expanded(
          child: Text.rich(TextSpan(
              children: [
                TextSpan(text: '${'tIagreeTo'.tr} ', style: Theme.of(context).textTheme.bodySmall,),
                TextSpan(text: 'tPrivacy'.tr, style: Theme.of(context).textTheme.bodyMedium!.apply(
                    color: dark ? TColors.white:TColors.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: dark ? TColors.white:TColors.primary
                )),
                TextSpan(text: ' ${'tAnd'.tr} ', style: Theme.of(context).textTheme.bodySmall),
                TextSpan(text: 'tTermsofuse'.tr, style: Theme.of(context).textTheme.bodyMedium!.apply(
                    color: dark ? TColors.white:TColors.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: dark ? TColors.white:TColors.primary
                )),
              ]
          )),
        )
      ],
    );
  }
}