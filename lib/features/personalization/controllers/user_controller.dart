import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:project_okai/utils/popups/full_screen_loader.dart';

import '../../../data/repositories/authentication/authentication_repostitory.dart';
import '../../../data/repositories/user/user_repositories.dart';
import '../../../utils/constanst/image_strings.dart';
import '../../../utils/helpers/network_manager.dart';
import '../../../utils/popups/loader.dart';
import '../../authencation/models/user_models.dart';

class UserController extends GetxController{
  static UserController get instance =>Get.find();

  final profileLoading = false.obs;
  final imageUploading = false.obs;

  final userRepository=UserRepository.instance;
  final userName=TextEditingController();
  final email=TextEditingController();
  final phoneNumber=TextEditingController();
  final userId=TextEditingController();
  GlobalKey<FormState> updateUserProfileFormKey= GlobalKey<FormState>();

  GlobalKey<FormState> changeUsernameFormKey = GlobalKey<FormState>();
  final changeName = TextEditingController();

  final changePhoneNumber = TextEditingController();
  GlobalKey<FormState> changePhoneNumberFormKey = GlobalKey<FormState>();

  final oldPassword = TextEditingController();
  final newPassword = TextEditingController();
  final confirmPassword = TextEditingController();
  final hideOldPassword = true.obs;
  final hideNewPassword = true.obs;
  final hideConfirmPassword = true.obs;
  GlobalKey<FormState> changePasswordFormKey = GlobalKey<FormState>();
  final hasPassword = false.obs;

  Rx<UserModel> user=UserModel.empty().obs;
  @override
  void onInit(){
    super.onInit();
    fetchUserRecord();
  }

  Future<void> fetchUserRecord() async{
    try{
      profileLoading.value=true;
       final user=await userRepository.fetchUserDetails();
       this.user(user);
       checkIfUserHasPassword();
    }catch(e){
      user(UserModel.empty());
    }finally{
      profileLoading.value =false;
    }
  }

  Future<void> saveUserRecord(UserCredential? userCredential) async {
    try {
      if (userCredential == null) return;

      final userId = userCredential.user!.uid;

      final userExist = await userRepository.fetchUserDetailsById(userId);
      if(userExist.id.isNotEmpty){
        user(userExist);
        return;
      }

      final username = UserModel.generateUsername(userCredential.user!.displayName ?? '');

      final newUser = UserModel(
        id: userId,
        userName: username,
        email: userCredential.user!.email ?? '',
        phoneNumber: userCredential.user!.phoneNumber ?? '',
        profilePicture: userCredential.user!.photoURL ?? '',
        favourites: [],
      );

      await userRepository.saveUserRecord(newUser);

      user(newUser);

    } catch (e) {
      TLoaders.errorSnackBar(title: 'Notification11'.tr,message: e.toString());
    }
  }
  Future<void> updateUserProfile() async {
    try {
      TFullScreenLoader.openLoadingDialog(
        'tWeareupdating'.tr,
        TImages.docerAnimation,
      );

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        TFullScreenLoader.stopLoading();
        return;
      }

      if (!updateUserProfileFormKey.currentState!.validate()) {
        TFullScreenLoader.stopLoading();
        return;
      }

      if (phoneNumber.text.trim() != user.value.phoneNumber) {
        final isPhoneNumberTaken = await userRepository.isPhoneNumberTaken(phoneNumber.text.trim());
        if (isPhoneNumberTaken) {
          TFullScreenLoader.stopLoading();
          TLoaders.errorSnackBar(title: 'Lỗi', message: 'Số điện thoại này đã được sử dụng bởi một tài khoản khác.');
          return;
        }
      }

      final updatedUser = UserModel(
        id: user.value.id,
        userName: userName.text.trim(),
        email: email.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        profilePicture: user.value.profilePicture,
        favourites: user.value.favourites,
      );


      await userRepository.updateUserDetails(updatedUser);

      user.value = updatedUser;

      // Remove Loader
      TFullScreenLoader.stopLoading();

      // Show Success Message
      TLoaders.successSnackBar(
        title: 'tCongratulations'.tr,
        message: 'tYourProfileHas'.tr,
      );

      Get.back();
    }  catch(e){
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'Notification11'.tr,message: e.toString());
    }
  }
  /// Upload Profile Picture
  uploadUserProfilePicture() async {
    try {
      final image = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 70, maxHeight: 512, maxWidth: 512);
      if (image != null) {
        imageUploading.value = true;

        final uploadedImage = await userRepository.uploadImage('Users/Images/Profile/', image);

        Map<String, dynamic> newImage = {'profilePicture': uploadedImage};
        await userRepository.updateSingleField(newImage);

        user.value.profilePicture = uploadedImage;
        user.refresh();

        imageUploading.value = false;
        TLoaders.successSnackBar(title: 'tCongratulations'.tr, message: 'tYoureProfile'.tr);
      }
    } catch(e){
      imageUploading.value = false;
      TLoaders.errorSnackBar(title: 'Notification11'.tr,message: e.toString());
    }
  }

  ///Update Name
  Future<void> updateUserName() async {
    try {
      TFullScreenLoader.openLoadingDialog('tWeareupdating1'.tr, TImages.docerAnimation);

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        TFullScreenLoader.stopLoading();
        return;
      }

      if (!changeUsernameFormKey.currentState!.validate()) {
        TFullScreenLoader.stopLoading();
        return;
      }

      Map<String, dynamic> name = {'userName': changeName.text.trim()};
      await userRepository.updateSingleField(name);

      user.value.userName = changeName.text.trim();
      userName.text = changeName.text.trim();
      user.refresh();

      TFullScreenLoader.stopLoading();

      TLoaders.successSnackBar(title: 'tCongratulations'.tr, message: 'tYourProfileHas1'.tr);
      await Future.delayed(const Duration(seconds: 1));
      Get.back();

    } catch (e) {
      TFullScreenLoader.stopLoading();

      TLoaders.errorSnackBar(title: 'Notification11'.tr, message: e.toString());
    }
  }

  ///Update phone
  Future<void> updatePhoneNumber() async {
    try {
      TFullScreenLoader.openLoadingDialog('tUpdatingPhoneNumber'.tr, TImages.docerAnimation);

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        TFullScreenLoader.stopLoading();
        return;
      }

      if (!changePhoneNumberFormKey.currentState!.validate()) {
        TFullScreenLoader.stopLoading();
        return;
      }

      final newPhoneNumber = changePhoneNumber.text.trim();

      final isPhoneNumberTaken = await userRepository.isPhoneNumberTaken(newPhoneNumber);
      if (isPhoneNumberTaken) {
        TFullScreenLoader.stopLoading();
        TLoaders.errorSnackBar(title: 'tErrorTitle'.tr, message: 'tPhoneNumberExists'.tr);
        return;
      }

      Map<String, dynamic> data = {'phoneNumber': newPhoneNumber};
      await userRepository.updateSingleField(data);

      user.value.phoneNumber = newPhoneNumber;
      phoneNumber.text = newPhoneNumber;
      user.refresh();

      TFullScreenLoader.stopLoading();

      TLoaders.successSnackBar(title: 'tSuccess'.tr, message: 'tPhoneNumberUpdated'.tr);

      await Future.delayed(const Duration(seconds: 1));
      Get.back();
    } catch (e) {
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'tErrorTitle'.tr, message: e.toString());
    }
  }
  /// Change password
  Future<void> changePassword() async {
    try {
      TFullScreenLoader.openLoadingDialog('tProcessingShort'.tr, TImages.docerAnimation);
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        TFullScreenLoader.stopLoading();
        return;
      }

      if (!changePasswordFormKey.currentState!.validate()) {
        TFullScreenLoader.stopLoading();
        return;
      }

      if (newPassword.text.trim() != confirmPassword.text.trim()) {
        TFullScreenLoader.stopLoading();
        TLoaders.errorSnackBar(title: 'tErrorTitle'.tr, message: 'tPasswordsDoNotMatch'.tr);
        return;
      }

      await AuthenticationRepository.instance.reAuthenticateWithEmailAndPassword(user.value.email, oldPassword.text.trim());

      await AuthenticationRepository.instance.updatePassword(newPassword.text.trim());

      TFullScreenLoader.stopLoading();

      TLoaders.successSnackBar(title: 'tSuccess'.tr, message: 'tPasswordChangedSuccess'.tr);

      oldPassword.clear();
      newPassword.clear();
      confirmPassword.clear();

      await Future.delayed(const Duration(seconds: 1));
      Get.back();

    } on FirebaseAuthException catch (e) {
      TFullScreenLoader.stopLoading();
      if (e.code == 'wrong-password') {
        TLoaders.successSnackBar(title: 'tSuccess'.tr, message: 'tPasswordChangedSuccess'.tr);
      } else {
        TLoaders.errorSnackBar(title: 'tErrorTitle'.tr, message: e.message ?? 'tAuthError'.tr);
      }
    } catch (e) {
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'tErrorTitle'.tr, message: e.toString());
    }
  }
  void checkIfUserHasPassword() {
    hasPassword.value = AuthenticationRepository.instance.hasPasswordProvider();
  }

  Future<void> createPassword() async {
    try {
      TFullScreenLoader.openLoadingDialog('tCreatingPassword'.tr, TImages.docerAnimation);

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        TFullScreenLoader.stopLoading();
        return;
      }

      if (!changePasswordFormKey.currentState!.validate()) {
        TFullScreenLoader.stopLoading();
        return;
      }

      if (newPassword.text.trim() != confirmPassword.text.trim()) {
        TFullScreenLoader.stopLoading();
        TLoaders.errorSnackBar(title: 'tErrorTitle'.tr, message: 'tPasswordsDoNotMatch'.tr);
        return;
      }

      await AuthenticationRepository.instance.linkEmailAndPassword(user.value.email, newPassword.text.trim());

      hasPassword.value = true;

      TFullScreenLoader.stopLoading();
      TLoaders.successSnackBar(title: 'tSuccess'.tr, message: 'tPasswordCreatedSuccess'.tr);

      newPassword.clear();
      confirmPassword.clear();

      await Future.delayed(const Duration(seconds: 1));
      Get.back();

    } catch (e) {
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'tErrorTitle'.tr, message: e.toString());
    }
  }

}