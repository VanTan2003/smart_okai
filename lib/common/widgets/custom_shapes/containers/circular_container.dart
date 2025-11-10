import 'package:flutter/cupertino.dart';

import '../../../../utils/constanst/colors.dart';
import '../../../../utils/constanst/responsive_size.dart';

class TCircularContainer extends StatelessWidget {
  const TCircularContainer({
    super.key,
    this.child,
    this.margin,
    this.padding,
    this.width = 400,
    this.height = 400,
    this.radius = 400,
    this.showBorder = false,
    this.backgroundColor = TColors.white,
    this.borderColor = TColors.borderPrimary,
  });

  final Widget? child;
  final double? width;
  final double radius;
  final double? height;
  final bool showBorder;
  final Color borderColor;
  final Color backgroundColor;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    return Container(
      width: width != null ? TResponsiveSize.getWidth(width!) : null,
      height: height != null ? TResponsiveSize.getWidth(height!) : null,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(radius)),
        border: showBorder ? Border.all(color: borderColor) : null,
      ),
      child: child,
    );
  }
}