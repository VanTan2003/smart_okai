import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constanst/sizes.dart';
import '../../../utils/device/device_utility.dart';

class TAppBar extends StatelessWidget implements PreferredSizeWidget {
  const TAppBar({
    super.key,
    this.title,
    this.showBackArrow = false,
    this.leadingIcon,
    this.leadingOnPressed,
    this.acctions, this.bottom
  });

  final Widget? title;
  final bool showBackArrow;
  final IconData? leadingIcon;
  final List<Widget>? acctions;
  final VoidCallback? leadingOnPressed;
  final PreferredSizeWidget? bottom;
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.symmetric(horizontal: TSizes.md),
      child: AppBar(
         automaticallyImplyLeading: false,
         leading: showBackArrow
             ? IconButton(onPressed: ()=> Get.back(), icon: const Icon(Iconsax.arrow_left))
             : leadingIcon!= null ? IconButton(onPressed: leadingOnPressed, icon: Icon(leadingIcon)): null,
         title: title,
         actions: acctions,
         bottom: bottom,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(TDeviceUtils.getAppBarHeight() + (bottom?.preferredSize.height ?? 0));
}
