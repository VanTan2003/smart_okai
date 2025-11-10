
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:project_okai/data/repositories/authentication/authentication_repostitory.dart';

import '../../../features/authencation/models/user_models.dart';
import '../../../utils/exceptions/firebase_exceptions.dart';
import '../../../utils/exceptions/format_exceptions.dart';
import '../../../utils/exceptions/platform_exceptions.dart';

class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  // final _firebaseStorage = FirebaseStorage.instance;

  /// Function to save user data to Firestore.
  Future<void> saveUserRecord(UserModel user) async {
    try {
      await _db.collection("Users").doc(user.id).set(user.toJson());
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'tTextError'.tr;
    }
  }
  /// Phone check
  Future<bool> isPhoneNumberTaken(String phoneNumber) async {
    try {
      final query = await _db.collection('Users').where('phoneNumber', isEqualTo: phoneNumber).limit(1).get();
      return query.docs.isNotEmpty;
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'tTextError'.tr;
    }
  }
  ///Function to fetch user details based on user ID,
  Future<UserModel> fetchUserDetails() async {
    try {
      final doumentSnapshot = await _db.collection("Users").doc(AuthenticationRepository.instance.authUser.uid).get();
      if(doumentSnapshot.exists){
         return UserModel.fromSnapshot(doumentSnapshot);
      }else{
        return UserModel.empty();
      }
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'tTextError'.tr;
    }
  }
  ///Function to update user data in Firestore
  Future<void> updateUserDetails(UserModel updateUser) async {
    try {
      await _db.collection("Users").doc(updateUser.id).update(updateUser.toJson());
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'tTextError'.tr;
    }
  }
  ///Function to remove user dât from Firestore
  Future<void> removeUserDetails(String userId) async {
    try {
      await _db.collection("Users").doc(userId).delete();
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'tTextError'.tr;
    }
  }
  Future<String> uploadVideo(XFile video) async {
    try {
      final cloudinary = CloudinaryPublic(
        'dbqwu41uc',
        'levantan',
        cache: false,
      );

      CloudinaryResponse response = await cloudinary.uploadFile(
        CloudinaryFile.fromFile(
          video.path,
          resourceType: CloudinaryResourceType.Video,
        ),
      );
      return response.secureUrl;
    } catch (e) {
      throw 'tTextError'.tr;
    }
  }
  Future<String> uploadImage(String path, XFile image) async {
    try {
      final cloudinary = CloudinaryPublic(
        'dbqwu41uc',
        'levantan',
        cache: false,
      );
      CloudinaryResponse response = await cloudinary.uploadFile(
        CloudinaryFile.fromFile(image.path, resourceType: CloudinaryResourceType.Image),
      );
      return response.secureUrl;
    } on CloudinaryException catch (e) {
      print('Cloudinary Exception: ${e.message}');
      throw 'tCloudinarysub'.tr;

    } catch (e) {
      throw 'tTextError'.tr;
    }
  }
  /// Update any field in specific Users Collection
  Future<void> updateSingleField(Map<String, dynamic> json) async {
    try {
      final userId = AuthenticationRepository.instance.authUser.uid;
      if (userId.isEmpty) {
        throw 'User not authenticated. Please log in again.';
      }
      await _db.collection("Users").doc(userId).update(json);
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'tTextError'.tr;
    }
  }
  Future<UserModel> fetchUserDetailsById(String userId) async {
    try {
      final doumentSnapshot = await _db.collection("Users").doc(userId).get();
      if(doumentSnapshot.exists){
        return UserModel.fromSnapshot(doumentSnapshot);
      } else {
        return UserModel.empty();
      }
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'tTextError'.tr;
    }
  }

}