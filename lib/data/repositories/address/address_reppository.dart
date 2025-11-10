import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../../features/personalization/models/address_model.dart';
import '../authentication/authentication_repostitory.dart';

class AddressReppository extends GetxController {
  static AddressReppository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  Future<List<AddressModel>> fetchUserAddresses() async {
    try {
      final userId = AuthenticationRepository.instance.authUser.uid;
      if (userId.isEmpty) throw 'tAddressRepoErrorFindingUser'.tr;

      final result= await _db.collection('Users').doc(userId).collection('Addresses').get();

      return result.docs.map((documentSnapshot) => AddressModel.fromDocumentSnapshot(documentSnapshot)).toList();
    } catch (e) {
      throw 'tAddressRepoErrorFetching'.tr;
    }
  }

  Future<void> updateSelectedField (String addressId, bool selected) async{
    try{
      final userId = AuthenticationRepository.instance.authUser.uid;
      await _db.collection('Users').doc(userId).collection('Addresses').doc(addressId).update({'SelectedAddress':selected});
    }catch (e){
      throw 'tAddressRepoErrorUpdatingSelection'.tr;
    }
  }

  Future<String> addAddress(AddressModel address) async {
    try {
      final userId = AuthenticationRepository.instance.authUser.uid;
      final currentAddress = await _db.collection('Users').doc(userId).collection('Addresses').add(address.toJson());
      return currentAddress.id;
    } catch (e) {
      throw 'tAddressRepoErrorSaving'.tr;
    }
  }

  Future<void> updateAddress(AddressModel address) async {
    try {
      final userId = AuthenticationRepository.instance.authUser.uid;
      await _db.collection('Users').doc(userId).collection('Addresses').doc(address.id).update(address.toJson());
    } catch (e) {
      throw 'tAddressRepoErrorUpdating'.tr;
    }
  }

  Future<void> deleteAddress(String addressId) async {
    try {
      final userId = AuthenticationRepository.instance.authUser.uid;
      await _db.collection('Users').doc(userId).collection('Addresses').doc(addressId).delete();
    } catch (e) {
      throw 'tAddressRepoErrorDeleting'.tr;
    }
  }
}