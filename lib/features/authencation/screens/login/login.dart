import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/authencation/screens/login/widgets/login_form.dart';
import 'package:project_okai/features/authencation/screens/login/widgets/login_header.dart';
import '../../../../common/styles/spacing_styles.dart';
import '../../../../common/widgets/login_singup/form_divider.dart';
import '../../../../common/widgets/login_singup/social_buttons.dart';
import '../../../../utils/constanst/sizes.dart';
class LoginScreen extends StatelessWidget{
  const LoginScreen ({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
            padding: TSpacingStyle.paddingWidthAppBarHeight,
            child: Column(
              children: [
                ///Header
                TLoginHeader(),
                ///Login Form
                TLoginForm(),
                ///Divider
                TFormDivider(dividerText: 'orSinginWith'.tr.capitalize!),
                const SizedBox(height: TSizes.spaceBtwSections/2,),
                ///Footer
                TSocialButtons(),
              ],
            ),
          ),
        ),
      );
  }
}




