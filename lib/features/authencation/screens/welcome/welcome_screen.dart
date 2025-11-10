import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/animations/fade_in_animation/animation_design.dart';
import '../../../../utils/animations/fade_in_animation/fade_in_animation_controller.dart';
import '../../../../utils/animations/fade_in_animation/fade_in_animation_model.dart';
import '../../../../utils/constanst/colors.dart';
import '../../../../utils/constanst/image_strings.dart';
import '../../../../utils/constanst/sizes.dart';
import 'package:country_flags/country_flags.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../login/login.dart';
import '../singup/singup.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FadeInAnimationController());
    controller.animationIn();

    var mediaQuery = MediaQuery.of(context);
    var width = mediaQuery.size.width;
    var height = mediaQuery.size.height;
    final dark = THelperFunctions.isDarkMode(context);

    return SafeArea(
      child: Scaffold(
        backgroundColor: dark ? TColors.primary : TColors.secondary,
        body: Stack(
          children: [
            TFadeInAnimation(
              isTwoWayAnimation: false,
              durationInMs: 1200,
              animate: TAnimatePosition(
                bottomAfter: 0,
                bottomBefore: -100,
                leftBefore: 0,
                leftAfter: 0,
                topAfter: 0,
                topBefore: 0,
                rightAfter: 0,
                rightBefore: 0,
              ),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(TSizes.defaultSpace),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Hero(
                        tag: 'welcome-image-tag',
                        child: Image(image: const AssetImage(TImages.tWelcomeScreenImage), width: width * 0.7, height: height * 0.6),
                      ),
                      const SizedBox(height: TSizes.spaceBtwSections/5),
                      Column(
                        children: [
                          Text('tWelcomeTitle'.tr, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
                          const SizedBox(height: TSizes.sm),
                          Text('tWelcomeSubTitle'.tr, style: Theme.of(context).textTheme.bodyLarge, textAlign: TextAlign.center),
                        ],
                      ),
                      const SizedBox(height: TSizes.spaceBtwSections/1.3),
                      Row(
                        children: [
                          Expanded(child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: dark ? TColors.white : TColors.black,
                                side: BorderSide(color: dark ? TColors.white : TColors.black),
                                padding: const EdgeInsets.symmetric(vertical: TSizes.buttonHeight),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(TSizes.borderRadiusLg)),
                              ),
                              onPressed: () => Get.to(() => const LoginScreen()),
                              child: Text('tLogin'.tr.toUpperCase()))),
                          const SizedBox(width: 10.0),
                          Expanded(child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                foregroundColor: dark ? TColors.black : TColors.white,
                                backgroundColor: dark ? TColors.secondary : TColors.black,
                                side: BorderSide(color: dark ? TColors.black : TColors.secondary),
                                padding: const EdgeInsets.symmetric(vertical: TSizes.buttonHeight),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(TSizes.borderRadiusLg)),
                              ),
                              onPressed: () => Get.to(() => const SingupScreen()),
                              child: Text('tSignup'.tr.toUpperCase()))),
                        ],
                      ),
                      const SizedBox(height: TSizes.spaceBtwSections),
                      ///đổi ngôn ngữ
                      TextButton(
                        onPressed: () {
                          if (Get.locale == const Locale('vi', 'VN')) {
                            Get.updateLocale(const Locale('en', 'US'));
                          } else {
                            Get.updateLocale(const Locale('vi', 'VN'));
                          }
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Get.locale == const Locale('vi', 'VN')
                                ? ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: CountryFlag.fromCountryCode(
                                'VN',
                                height: 20,
                                width: 30,
                              ),
                            )
                                : ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: CountryFlag.fromCountryCode(
                                'GB',
                                height: 20,
                                width: 30,
                              ),
                            ),
                            const SizedBox(width: TSizes.sm),
                            Text(
                              'tSwitchToVietnamese'.tr,
                              style: TextStyle(color: dark ? TColors.white : TColors.black),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}