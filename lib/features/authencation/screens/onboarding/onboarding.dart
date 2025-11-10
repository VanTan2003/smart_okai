import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/authencation/screens/onboarding/widgets/onboarding_dot_navigatiton.dart';
import 'package:project_okai/features/authencation/screens/onboarding/widgets/onboarding_next_button.dart';
import 'package:project_okai/features/authencation/screens/onboarding/widgets/onboarding_page.dart';
import 'package:project_okai/features/authencation/screens/onboarding/widgets/onboarding_skip.dart';

import '../../../../utils/constanst/image_strings.dart';
import '../../controllers/onboarding/onboarding_controller.dart';

class OnBoardingScreen extends StatelessWidget{
  const OnBoardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final controller =Get.put(OnBoardingControler());

    return Scaffold(
      body: Stack(
        children: [
          /// Horizontal Scrollable Pages
          PageView(
            controller: controller.pageController,
             onPageChanged: controller.updatePageIndicator,
             children: [
               OnBoardingPage(
                 image: TImages.onBoardingImage1,
                 title: 'tOnBoardingTitle1'.tr,
                 subTitle: 'tOnBoardingSubTitle1'.tr,),
               OnBoardingPage(
                 image: TImages.onBoardingImage1,
                 title: 'tOnBoardingTitle2'.tr,
                 subTitle: 'tOnBoardingSubTitle2'.tr,),
               OnBoardingPage(
                 image: TImages.onBoardingImage1,
                 title: 'tOnBoardingTitle3'.tr,
                 subTitle: 'tOnBoardingSubTitle3'.tr,),
             ],
          ),
          /// Skip button
          const OnBoardingSkip(),

          /// Dot Navigation SmoothPageIndicator
          const OnBoardingDotNavigation(),
          /// Circular
          const OnBoardingNextButton()
        ],
      ),
    );
  }
}


