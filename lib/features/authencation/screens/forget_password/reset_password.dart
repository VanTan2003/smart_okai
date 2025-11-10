import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/authencation/controllers/forget_password/forget_password_controller.dart';

import '../../../../utils/constanst/image_strings.dart';
import '../../../../utils/constanst/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../login/login.dart';

class ResetPasswordScreen extends StatelessWidget{
  const ResetPasswordScreen ({super.key, required this.email});

  final String email;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: () => Get.back(), icon: const Icon(CupertinoIcons.clear))
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ///Image
            Image(
              image: const AssetImage(TImages.deliveredEmailIllustration),
              width: THelperFunctions.screenWidth() * 0.6,
            ),
            const SizedBox(height: TSizes.spaceBtwItems,),
            ///Title & SubTitle
            Text('tPasswordTitle'.tr,style: Theme.of(context).textTheme.headlineMedium,textAlign: TextAlign.center,),
            const SizedBox(height: TSizes.spaceBtwItems * 1.2,),
            Text('tPasswordSubTitle'.tr,style: Theme.of(context).textTheme.labelMedium,textAlign: TextAlign.center,),
            const SizedBox(height: TSizes.spaceBtwItems * 1.5,),
            ///Buttons
            SizedBox(width: double.infinity,child: ElevatedButton(onPressed:()=>(()=> const LoginScreen()), child: Text('tDone'.tr)),),
            const SizedBox(height: TSizes.spaceBtwItems,),
            SizedBox(width: double.infinity,child: TextButton(onPressed: ()=> ForgetPasswordController.instance.resendPasswordResetEmail(email), child: Text('resendEmail'.tr)) ,),
          ],
        ),
      ),
    );
  }
}