import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../../../common/widgets/product_cart/cart/cart_menu_icon.dart';
import '../../../../../../../common/widgets/product_cart/cart/notification_icon.dart';
import '../../../../../../../common/widgets/shimmers/shimmer.dart';
import '../../../../../../../utils/constanst/colors.dart';
import '../../../../personalization/controllers/user_controller.dart';

class TProductAppBar1 extends StatelessWidget {

  const TProductAppBar1();

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    return TAppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('homeAppbarTitle'.tr,
              style: Theme.of(context).textTheme.labelMedium!.apply(color: TColors.grey)),
          Obx(() {
            if (controller.profileLoading.value) {
              return const TShimmerEffect(width: 80, height: 15);
            } else {
              return Text(
                controller.user.value.userName,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall!
                    .apply(color: TColors.white),
              );
            }
          }),
        ],
      ),
      acctions: [
        TCartNotificationicon(
          onPressed: () {  },
          iconColor: TColors.white,
        ),
        const SizedBox(width: 5),
        TCartCountericon(
          onPressed: () {},
          iconColor: TColors.white,
        )
      ],
    );
  }
}