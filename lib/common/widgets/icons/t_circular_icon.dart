import 'package:flutter/material.dart';
import '../../../utils/constanst/colors.dart';
import '../../../utils/constanst/responsive_size.dart';
import '../../../utils/constanst/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';

class TCirculaIcon extends StatelessWidget {
  const TCirculaIcon({
    super.key,
    this.width,
    this.height,
    this.size = TSizes.lg,
    required this.icon,
    this.color,
    this.backgroundColor,
    this.onPressed,
  });

 final double? width, height, size;
 final IconData icon;
 final Color? color;
 final Color? backgroundColor;
 final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    final dark= THelperFunctions.isDarkMode(context);
    return Container(
      width: width != null ? TResponsiveSize.getWidth(width!) : null,
      height: height != null ? TResponsiveSize.getWidth(height!) : null,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(100)),
        color: backgroundColor != null ? backgroundColor! : dark ? TColors.black.withOpacity(0.9) : TColors.white.withOpacity(0.9),
      ),
      child: IconButton(onPressed:onPressed, icon: Icon(icon, color: color, size: size,)),
    );
  }
}