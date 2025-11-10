import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/repositories/authentication/authentication_repostitory.dart';
import '../../../../utils/constanst/image_strings.dart';
import '../../../../utils/constanst/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../controllers/signup/verify_email_controller.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({
    super.key, this.email,
  });

  final String? email;

  @override
  Widget build(BuildContext context) {
    final controller=Get.put( VerifyEmailController());
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: () => AuthenticationRepository.instance.logout(), icon: const Icon(CupertinoIcons.clear))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
            padding: EdgeInsets.all(TSizes.defaultSpace),
            child: Column(
              children: [
                 ///Image
                Image(
                  image: const AssetImage(TImages.deliveredEmailIllustration),
                  width: THelperFunctions.screenWidth() * 0.6,
                ),
                const SizedBox(height: TSizes.spaceBtwItems,),
                ///Title & SubTitle
                Text('confirmEmail'.tr,style: Theme.of(context).textTheme.headlineMedium,textAlign: TextAlign.center,),
                const SizedBox(height: TSizes.spaceBtwItems,),
                Text(email ?? '',style: Theme.of(context).textTheme.labelLarge,textAlign: TextAlign.center,),
                const SizedBox(height: TSizes.spaceBtwItems,),
                Text('confirmEmailSubTitle'.tr,style: Theme.of(context).textTheme.labelMedium,textAlign: TextAlign.center,),
                const SizedBox(height: TSizes.spaceBtwItems,),
                ///Buttons
                SizedBox(
                   width: double.infinity,
                   child: ElevatedButton(
                       onPressed: () => controller.checkEmailVerificationStatus(), 
                       child: Text('tContinue'.tr)),
                ),
                const SizedBox(height: TSizes.spaceBtwItems,),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(onPressed:()=>controller.sendEmailVerification(),
                      child: Text('resendEmail'.tr))
                  ,),
              ],
            ),
        ),
      ),
    );
  }
}