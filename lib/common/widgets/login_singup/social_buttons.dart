import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../features/authencation/controllers/signin/login_controller.dart';
import '../../../utils/constanst/colors.dart';
import '../../../utils/constanst/image_strings.dart';
import '../../../utils/constanst/responsive_size.dart';
import '../../../utils/constanst/sizes.dart';

class TSocialButtons extends StatelessWidget {
  const TSocialButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    final controller = Get.put(LoginController());

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: TColors.grey,
              width: TResponsiveSize.getSpacing(1), // Responsive border width
            ),
            borderRadius: BorderRadius.circular(
              TResponsiveSize.getSpacing(100), // Responsive border radius
            ),
          ),
          child: IconButton(
            onPressed: () => controller.googleSingin(),
            iconSize: TResponsiveSize.getSpacing(TSizes.iconMd), // Responsive icon button size
            padding: EdgeInsets.all(
              TResponsiveSize.getSpacing(12), // Responsive padding
            ),
            icon: Image(
              width: TResponsiveSize.getSpacing(TSizes.iconMd), // Responsive width
              height: TResponsiveSize.getSpacing(TSizes.iconMd), // Responsive height
              image: const AssetImage(TImages.google),
            ),
          ),
        ),
      ],
    );
  }
}