import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/authencation/screens/forget_password/reset_password.dart';

import '../../../../data/repositories/authentication/authentication_repostitory.dart';
import '../../../../utils/constanst/image_strings.dart';
import '../../../../utils/helpers/network_manager.dart';
import '../../../../utils/popups/full_screen_loader.dart';
import '../../../../utils/popups/loader.dart';

class ForgetPasswordController extends GetxController {
  static ForgetPasswordController get instance => Get.find();

  final email = TextEditingController();
  GlobalKey<FormState> forgetPassWordFormKey=GlobalKey<FormState>();

  sendPasswordResetEmail() async{
    try{
        TFullScreenLoader.openLoadingDialog('tProcessing'.tr, TImages.docerAnimation);

        final isConnected = await NetworkManager.instance.isConnected();
        if (!isConnected) {
          TFullScreenLoader.stopLoading();
          return;
        }
        // Validate form
        if (!forgetPassWordFormKey.currentState!.validate()) {
          TFullScreenLoader.stopLoading();
          return;
        }

        await AuthenticationRepository.instance.sendPasswordResetEmail(email.text.trim());

        TFullScreenLoader.stopLoading();

        TLoaders.successSnackBar(title: 'tEmailSent'.tr,message: 'tEmailsenSub1'.tr);

        Get.to(()=> ResetPasswordScreen(email: email.text.trim()));

    }catch(e){
       TFullScreenLoader.stopLoading();
       TLoaders.errorSnackBar(title: 'Notification11'.tr,message: e.toString());
    }
  }
  resendPasswordResetEmail(String email) async
  {
    try{
      TFullScreenLoader.openLoadingDialog('tProcessing'.tr, TImages.docerAnimation);

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        TFullScreenLoader.stopLoading();
        return;
      }
      // Validate form
      if (!forgetPassWordFormKey.currentState!.validate()) {
        TFullScreenLoader.stopLoading();
        return;
      }

      await AuthenticationRepository.instance.sendPasswordResetEmail(email);

      TFullScreenLoader.stopLoading();

      TLoaders.successSnackBar(title: 'tEmailSent'.tr,message: 'tEmailsenSub1'.tr);

    }catch(e){
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'Notification11'.tr,message: e.toString());
    }
  }
}
