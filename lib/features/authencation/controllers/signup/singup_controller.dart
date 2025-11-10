import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../data/repositories/authentication/authentication_repostitory.dart';
import '../../../../data/repositories/user/user_repositories.dart';
import '../../../../utils/constanst/image_strings.dart';
import '../../../../utils/helpers/network_manager.dart';
import '../../../../utils/popups/full_screen_loader.dart';
import '../../../../utils/popups/loader.dart';
import '../../../personalization/controllers/user_controller.dart';
import '../../models/user_models.dart';
import '../../screens/singup/verify_email.dart';
import 'package:flutter/services.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();
  final hidePassword = true.obs;
  final privacyPolicy = true.obs;
  final email = TextEditingController();
  final username = TextEditingController();
  final phonenumber = TextEditingController();
  final password = TextEditingController();
  GlobalKey<FormState> signupFormKey= GlobalKey<FormState>();

  void signup() async{
    try{
      //start loading
      TFullScreenLoader.openLoadingDialog('tWeareProcessing'.tr, TImages.docerAnimation);
      //Check internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        TFullScreenLoader.stopLoading();
        return;
      }
      // Validate form
      if (!signupFormKey.currentState!.validate()) {
        TFullScreenLoader.stopLoading();
        return;
      }

      if (!privacyPolicy.value) {
        TFullScreenLoader.stopLoading();
        TLoaders.warningSnackBar(
          title: 'tAcceptPrivacy'.tr,
          message: 'tInodertocreate'.tr,
        );
        return;
      }

      final isPhoneNumberTaken = await UserRepository.instance.isPhoneNumberTaken(phonenumber.text.trim());
      if (isPhoneNumberTaken) {
        TFullScreenLoader.stopLoading();
        TLoaders.warningSnackBar(
          title: 'Title'.tr,
          message: 'Message'.tr,
        );
        return;
      }
      //Register user
      final userCredential =  await AuthenticationRepository.instance.registerWithEmailAndPassword(email.text.trim(), password.text.trim());
      //Save authenticated
      final newUser=UserModel(
          id: userCredential.user!.uid,
          userName: username.text.trim(),
          email: email.text.trim(),
          phoneNumber: phonenumber.text.trim(),
          profilePicture: '',
          favourites: [],
      );
      final userRepository= UserRepository.instance;
      await userRepository.saveUserRecord(newUser);
      UserController.instance.user(newUser);

      TFullScreenLoader.stopLoading();

      TextInput.finishAutofillContext(shouldSave: true);

      TLoaders.successSnackBar(title: 'tCongratulations'.tr,message: 'tCongratulationsM'.tr);
      //Move to Verify
      Get.to(()=> VerifyEmailScreen(email: email.text.trim(),));
    }
    catch(e){
      TFullScreenLoader.stopLoading();
       //Show some Generic Error to the user
      TLoaders.errorSnackBar(title: 'Notification11'.tr,message: e.toString());
    }

  }
}
