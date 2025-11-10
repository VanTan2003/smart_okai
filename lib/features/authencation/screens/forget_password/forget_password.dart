import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/features/authencation/controllers/forget_password/forget_password_controller.dart';
import 'package:project_okai/utils/validators/validation.dart';
import '../../../../utils/constanst/sizes.dart';

class ForgetPasswordScreen extends StatelessWidget{
  const ForgetPasswordScreen ({super.key});
  @override
  Widget build(BuildContext context) {
    final controller=Get.put(ForgetPasswordController());
    return Scaffold(
       appBar: AppBar(),
       body: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               ///Headings
               Text('tForgetPasswordTitle'.tr,style: Theme.of(context).textTheme.headlineMedium,),
               const SizedBox(height: TSizes.spaceBtwItems,),
               Text('tForgetPasswordSubTitle'.tr,style: Theme.of(context).textTheme.labelMedium,),
               const SizedBox(height: TSizes.spaceBtwItems * 2 ,),
               ///Text field
               Form(
                 key: controller.forgetPassWordFormKey,
                 child: TextFormField(
                   controller: controller.email,
                   validator: TValidator.validateEmail,
                   decoration: InputDecoration(
                     labelText: 'tEmail'.tr,
                     prefixIcon: Icon(Iconsax.direct_right),
                   ),
                 ),
               ),
               const SizedBox(height: TSizes.spaceBtwItems),
               ///Submit Button
               SizedBox(
                   width: double.infinity,
                   child: ElevatedButton(onPressed: ()=>controller.sendPasswordResetEmail(), child: Text('submit'.tr)))
             ],
           ),
       ),
    );
  }
}