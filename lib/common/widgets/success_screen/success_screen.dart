import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../../../utils/constanst/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../styles/spacing_styles.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({
    super.key, required this.image, required this.Title, required this.subTitle, required this.onPressed,
  });
  final String image, Title, subTitle;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
            padding: TSpacingStyle.paddingWidthAppBarHeight * 2,
            child: Column(
              children: [
                ///Image
                Lottie.asset(
                  image,
                  width: THelperFunctions.screenWidth() * 0.6,
                ),
                const SizedBox(height: TSizes.spaceBtwItems,),
                ///Title & SubTitle
                Text(Title,style: Theme.of(context).textTheme.headlineMedium,textAlign: TextAlign.center,),
                const SizedBox(height: TSizes.spaceBtwItems,),
                Text(subTitle,style: Theme.of(context).textTheme.labelMedium,textAlign: TextAlign.center,),
                const SizedBox(height: TSizes.spaceBtwItems,),
                ///Buttons
                SizedBox(width: double.infinity,child: ElevatedButton(onPressed:onPressed, child: Text('tContinue'.tr)) ,),
              ],
        ),
        ),
      ),
    );
  }
}