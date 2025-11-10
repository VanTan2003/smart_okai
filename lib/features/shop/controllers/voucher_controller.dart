import 'package:get/get.dart';
import 'package:project_okai/features/shop/models/voucher_model.dart';
import 'package:project_okai/utils/popups/loader.dart';

import '../../../data/repositories/voucher/voucher_repository.dart';

class VoucherController extends GetxController {
  static VoucherController get instance => Get.find();

  final voucherRepository = Get.put(VoucherRepository());
  final RxList<PromotionModel> publicVouchers = <PromotionModel>[].obs;
  final RxList<PromotionModel> userVouchers = <PromotionModel>[].obs;
  final RxSet<String> savedVoucherIds = <String>{}.obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    fetchPublicVouchers();
    fetchUserVouchers();
    super.onInit();
  }

  List<PromotionModel> get expiringSoonVouchers {
    final now = DateTime.now();
    return publicVouchers.where((promo) {
      return promo.validUntil.isAfter(now) &&
          promo.validUntil.difference(now).inDays <= 3;
    }).toList();
  }

  Future<void> fetchPublicVouchers() async {
    try {
      isLoading.value = true;
      final vouchers = await voucherRepository.fetchAvailablePublicVouchers();
      publicVouchers.assignAll(vouchers);
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Notification11'.tr, message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchUserVouchers() async {
    try {
      isLoading.value = true;
      final vouchers = await voucherRepository.fetchUserSavedVouchers();
      userVouchers.assignAll(vouchers);
      updateSavedVoucherIds();
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Notification11'.tr, message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> saveVoucher(String voucherId) async {
    if (savedVoucherIds.contains(voucherId)) {
      TLoaders.warningSnackBar(title: 'tVoucherAlreadySavedTitle'.tr, message: 'tVoucherAlreadySavedMessage'.tr);
      return;
    }

    try {
      await voucherRepository.saveVoucherForUser(voucherId);
      savedVoucherIds.add(voucherId);

      final savedVoucher = publicVouchers.firstWhereOrNull((v) => v.id == voucherId);
      if (savedVoucher != null) {
        userVouchers.add(savedVoucher);
      }

      TLoaders.successSnackBar(title: 'tVoucherSaveSuccessTitle'.tr, message: 'tVoucherSaveSuccessMessage'.tr);
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Notification11'.tr, message: e.toString());
    }
  }

  void updateSavedVoucherIds() {
    final ids = userVouchers.map((v) => v.id!).toSet();
    savedVoucherIds.assignAll(ids);
  }

  bool isVoucherSaved(String voucherId) {
    return savedVoucherIds.contains(voucherId);
  }
}