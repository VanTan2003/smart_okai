import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/common/widgets/shimmers/shimmer.dart';

import '../../../../../common/widgets/custom_shapes/containers/circular_container.dart';
import '../../../../../common/widgets/images/t_rounded_image.dart';
import '../../../../../utils/constanst/colors.dart';
import '../../../../../utils/constanst/sizes.dart';
import '../../../controllers/banner_controller3.dart';

class TPromoSlider3 extends StatelessWidget {
  const TPromoSlider3({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller=Get.put(BannerController3());
    return Obx(
            (){
          if(controller.isLoading.value) return const TShimmerEffect(width: double.infinity, height: 190);

          if(controller.banners.isEmpty){
            return  Center(child:Text('tNoData'.tr,) ,);
          }else{
            return SizedBox(
              child: Column(
                children: [
                  CarouselSlider(
                    options:CarouselOptions(
                      autoPlay: true,
                      autoPlayInterval: const Duration(seconds: 60),
                      autoPlayAnimationDuration: const Duration(milliseconds: 800),
                      autoPlayCurve: Curves.fastOutSlowIn,
                      viewportFraction: 1,
                      onPageChanged: (index, _)=>controller.updatePageIndicator(index),
                    ) ,
                    items:controller.banners.map((banner)=> AspectRatio(aspectRatio: 16/9,child: TRoundedImage(imageUrl: banner.imageUrl,isNetworkImage: true,onPressed: ()=>Get.toNamed(banner.targetScreen),fit: BoxFit.cover,))).toList(),
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems,),
                  Center(
                    child: Obx(
                          () => Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for(int i = 0;i < controller.banners.length;i++)
                            TCircularContainer(
                              width: 20,
                              height: 4,
                              margin: const EdgeInsets.only(right: 10),
                              backgroundColor: controller.carousalCurrentIndex.value == i ? TColors.primary : TColors.grey,
                            ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            );
          }
        }
    );
  }
}