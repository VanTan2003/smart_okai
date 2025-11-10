import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../data/repositories/authentication/authentication_repostitory.dart';
import '../../../../utils/constanst/image_strings.dart';
import '../../../../utils/helpers/network_manager.dart';
import '../../../../utils/popups/full_screen_loader.dart';
import '../../../../utils/popups/loader.dart';
import '../../../personalization/controllers/user_controller.dart';
import 'package:flutter/services.dart';


class LoginController extends GetxController {
  ///Variables
  final hidePassword = true.obs;
  final localStorage=GetStorage();
  final email = TextEditingController();
  final password = TextEditingController();
  GlobalKey<FormState> loginFormKey= GlobalKey<FormState>();
  final userController=UserController.instance;

  //Sing in with email and password
  Future<void> emailAndPasswordSignIn() async{
    try{
      if (!loginFormKey.currentState!.validate()) {
        TFullScreenLoader.stopLoading();
        return;
      }
      TextInput.finishAutofillContext(shouldSave: true);

      TFullScreenLoader.openLoadingDialog('tLogging'.tr, TImages.docerAnimation);
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        TFullScreenLoader.stopLoading();
        return;
      }
      // Validate form
      await AuthenticationRepository.instance.loginWithEmailAndPassword(email.text.trim(), password.text.trim());
      await UserController.instance.fetchUserRecord();

      TFullScreenLoader.stopLoading();

      AuthenticationRepository.instance.screenRedirect();

    }catch(e){
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'Notification11'.tr,message: e.toString());
    }
  }

  //Sign in with google
  Future<void> googleSingin() async{
    try{
      TFullScreenLoader.openLoadingDialog('tLogging'.tr, TImages.docerAnimation);
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        TFullScreenLoader.stopLoading();
        return;
      }

      //Google authentication
      await AuthenticationRepository.instance.signInWithGoogle();
      await UserController.instance.fetchUserRecord();

      //Remove loader
      TFullScreenLoader.stopLoading();

      //Redirect
      AuthenticationRepository.instance.screenRedirect();

    }catch(e){
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'Notification11'.tr,message: e.toString());
    }
  }
}
