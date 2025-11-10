import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/success_screen/success_screen.dart';
import '../../../../data/repositories/authentication/authentication_repostitory.dart';
import '../../../../utils/constanst/image_strings.dart';
import '../../../../utils/popups/loader.dart';

class VerifyEmailController extends GetxController {
  static VerifyEmailController get instance => Get.find();

  ///Send Email Whenever
  @override
  void onInit(){
    sendEmailVerification();
    setTimerForAutoRedirect();
    super.onInit();
  }

  void sendEmailVerification() async {
    try{
      await AuthenticationRepository.instance.sendEmailVerification();
      TLoaders.successSnackBar(title: 'tEmailSent'.tr,message:'tEmailSentSubtitle'.tr);
    }catch(e){
      TLoaders.errorSnackBar(title: 'Notification11'.tr,message: e.toString());
    }
  }
  ///Send Email Verification link

  ///Timer to automatically
  setTimerForAutoRedirect() {
    Timer.periodic(const Duration(seconds: 1), (timer) async {
      await FirebaseAuth.instance.currentUser?.reload();
      final user=FirebaseAuth.instance.currentUser;
      if(user?.emailVerified ?? false){
        timer.cancel();
        Get.off(()=> SuccessScreen(
            image: TImages.successfullyRegisterAnimation,
            Title: 'yourAccountCreatedTitle'.tr,
            subTitle: 'yourAccountCreatedSubTitle'.tr,
            onPressed: ()=> AuthenticationRepository.instance.screenRedirect()
        ));
      }
    });
  }

 ///Manually check if email verified
 checkEmailVerificationStatus () async{
   final currenUser = FirebaseAuth.instance.currentUser;
   if(currenUser != null && currenUser.emailVerified){
     Get.off(()=> SuccessScreen(
         image: TImages.successfullyRegisterAnimation,
         Title: 'yourAccountCreatedTitle'.tr,
         subTitle: 'yourAccountCreatedSubTitle'.tr,
         onPressed: ()=> AuthenticationRepository.instance.screenRedirect()
     ));
   }
 }
}

