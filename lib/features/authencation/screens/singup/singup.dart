import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/authencation/screens/singup/widgets/singup_form.dart';

import '../../../../common/widgets/login_singup/form_divider.dart';
import '../../../../common/widgets/login_singup/social_buttons.dart';
import '../../../../utils/constanst/sizes.dart';

class SingupScreen extends StatelessWidget {
  const SingupScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
     return Scaffold(
       appBar: AppBar(),
       body: SingleChildScrollView(
         child: Padding(
             padding: EdgeInsets.all(TSizes.defaultSpace),
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 ///title
                 Text('tSignUpTitle'.tr, style: Theme.of(context).textTheme.headlineMedium,),
                 const SizedBox(height: TSizes.spaceBtwSections,),
                 ///form
                 TSingupForm(),
                 const SizedBox(height: TSizes.spaceBtwSections,),
                 ///Divider
                 TFormDivider(dividerText: 'orSingupWith'.tr.capitalize!),
                 const SizedBox(height: TSizes.spaceBtwSections,),
                 ///Social button
                 const TSocialButtons(),
               ],
             ),
         ),
       ) ,
     );
  }
}

