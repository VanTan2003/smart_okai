import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/shop/models/banners_model.dart';

import '../../../utils/exceptions/firebase_exceptions.dart';
import '../../../utils/exceptions/firebaseauth_auth_exceptions.dart';
import '../../../utils/exceptions/format_exceptions.dart';
import '../../../utils/exceptions/platform_exceptions.dart';

class BannerRepository1 extends GetxController {
  static BannerRepository1 get instance => Get.find();
  final _db = FirebaseFirestore.instance;

  Future<List<BannerModel>> fetchBanner() async {
    try {
        final result = await _db.collection('Banners1').where('Active',isEqualTo: true).get();
        return result.docs.map((documentSnapshot)=> BannerModel.fromSnapshot(documentSnapshot)).toList();
    } on FirebaseAuthException catch (e) {
      throw TFirebaseAuthException(e.code).message;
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