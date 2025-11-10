import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../screens/welcome/welcome_screen.dart';

class OnBoardingControler extends GetxController{
  static OnBoardingControler get instance => Get.find();

  final pageController=PageController();
  Rx<int> currentPageIndex =0.obs;
  //Update Crurrent Index when Page Scroll
  void updatePageIndicator(index)=> currentPageIndex.value= index;
  //Jump to the specific dot selected page
  void dotNavigatinonClick(index){
    currentPageIndex.value=index;
    pageController.jumpTo(index);
  }
  //Update Current Index & jump to the next page
  void nextPage(){
    if(currentPageIndex.value ==2){
        final storage=GetStorage();
        if(kDebugMode){
          print('====================GET STORAGE==========================');
          print(storage.read('IsFirstTime'));
        }

        storage.write('IsFirstTime', false);
        Get.offAll(const WelcomeScreen());
    }else{
      int page= currentPageIndex.value + 1;
      pageController.jumpToPage(page);
    }
  }
  //Update Current Index & jump to the last Page
  void skipPage(){
    Get.offAll(const WelcomeScreen());
  }
}