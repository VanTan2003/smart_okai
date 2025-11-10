// lib/common/widgets/appbar/search_container.dart (Đã cập nhật)

import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../utils/constanst/colors.dart';
import '../../../../utils/constanst/responsive_size.dart';
import '../../../../utils/constanst/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';

class TSearchContainer extends StatelessWidget {
  const TSearchContainer({
    super.key,
    required this.text,
    this.icon = Iconsax.search_normal,
    this.showBackground = true,
    this.showBorder = true,
    this.onChanged,
    this.onIconPressed,
    this.controller,
  });

  final String text;
  final IconData? icon;
  final bool showBackground, showBorder;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onIconPressed;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    final dark = THelperFunctions.isDarkMode(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: TResponsiveSize.getSpacing(TSizes.defaultSpace),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: text,
          hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: TResponsiveSize.getFontSize(12),
          ),
          prefixIcon: IconButton(
            onPressed: onIconPressed,
            icon: Icon(icon, color: TColors.darkerGrey),
          ),
          filled: showBackground,
          fillColor: showBackground
              ? (dark ? TColors.black : TColors.white)
              : Colors.transparent,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(TSizes.cardRadiusLg)),
            borderSide: showBorder ? BorderSide(color: TColors.grey) : BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(TSizes.cardRadiusLg)),
            borderSide: showBorder ? BorderSide(color: TColors.grey) : BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius:BorderRadius.circular(TResponsiveSize.getSpacing(TSizes.cardRadiusLg)),
            borderSide: showBorder ? BorderSide(color: TColors.primary) : BorderSide.none,
          ),
        ),
      ),
    );
  }
}