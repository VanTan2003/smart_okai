import 'package:get/get.dart';
import 'package:project_okai/features/shop/models/banners_model.dart';

import '../../../data/repositories/banners/banner_repository3.dart';
import '../../../utils/popups/loader.dart';

class BannerController3 extends GetxController {

  final carousalCurrentIndex = 0.obs;
  final isLoading= false.obs;
  final RxList<BannerModel> banners=<BannerModel>[].obs;
  void updatePageIndicator(index){
    carousalCurrentIndex.value=index;
  }

  @override
  void onInit() {
    fetchBanner();
    super.onInit();
  }
  //Fetch Banner
  Future<void> fetchBanner() async{
    try{
      isLoading.value= true;

      final bannerRepo=Get.put(BannerRepository3());
      final banners=await bannerRepo.fetchBanner();

      this.banners.assignAll(banners);

    }catch(e){
      TLoaders.errorSnackBar(title: 'Notification11'.tr,message: e.toString());
    }finally{
      isLoading.value= false;
    }
  }
}
