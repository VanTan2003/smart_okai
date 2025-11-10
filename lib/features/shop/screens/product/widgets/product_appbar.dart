import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/common/widgets/shimmers/shimmer.dart';
import 'package:project_okai/features/personalization/controllers/user_controller.dart';

import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../common/widgets/product_cart/cart/cart_menu_icon.dart';
import '../../../../../utils/constanst/colors.dart';

class TProductAppBar extends StatelessWidget {
  const TProductAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    return TAppBar(title: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('homeAppbarTitle'.tr,style: Theme.of(context).textTheme.labelMedium!.apply(color: TColors.grey)),
        Obx(() {
          if (controller.profileLoading.value) {
            return const TShimmerEffect(width: 80, height: 15);
          }else{
          return Text(
            controller.user.value.userName,
            style: Theme.of(context)
                .textTheme
                .headlineSmall!
                .apply(color: TColors.white),
          );}
        }),
      ],
    ),
      acctions: [
        TCartCountericon(onPressed: (){},iconColor: TColors.white,)
      ],
    );
  }
}