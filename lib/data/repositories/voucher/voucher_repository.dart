import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:project_okai/data/repositories/authentication/authentication_repostitory.dart';

import '../../../features/shop/models/voucher_model.dart';

class VoucherRepository extends GetxController {
  static VoucherRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  Future<List<PromotionModel>> fetchAvailablePublicVouchers() async {
    try {
      final snapshot = await _db
          .collection('Vouchers')
          .where('isActive', isEqualTo: true)
          .where('validUntil', isGreaterThan: Timestamp.now())
          .get();
      final allActiveVouchers = snapshot.docs.map((doc) => PromotionModel.fromFirestore(doc)).toList();
      final availableVouchers = allActiveVouchers.where((promo) {
        return promo.usageLimit == 0 || promo.timesUsed < promo.usageLimit;
      }).toList();
      return availableVouchers;
    } catch (e) {
      throw 'tVoucherRepoErrorFetchingPublic'.tr;
    }
  }

  Future<void> saveVoucherForUser(String voucherId) async {
    try {
      final userId = AuthenticationRepository.instance.authUser.uid;
      if (userId.isEmpty) throw 'tVoucherRepoLoginRequiredToSave'.tr;

      await _db.collection('Users').doc(userId).collection('SavedVouchers').doc(voucherId).set({
        'savedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw 'tVoucherRepoErrorSavingUserVoucher'.tr;
    }
  }

  Future<List<PromotionModel>> fetchUserSavedVouchers() async {
    try {
      final userId = AuthenticationRepository.instance.authUser.uid;
      if (userId.isEmpty) throw 'tVoucherRepoErrorFindingUser'.tr;

      final savedVouchersSnapshot = await _db.collection('Users').doc(userId).collection('SavedVouchers').get();

      if (savedVouchersSnapshot.docs.isEmpty) {
        return [];
      }

      final voucherIds = savedVouchersSnapshot.docs.map((doc) => doc.id).toList();

      final vouchersResult = await _db
          .collection('Vouchers')
          .where(FieldPath.documentId, whereIn: voucherIds)
          .get();

      return vouchersResult.docs.map((doc) => PromotionModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw 'tVoucherRepoErrorFetchingUserVoucher'.tr;
    }
  }
}