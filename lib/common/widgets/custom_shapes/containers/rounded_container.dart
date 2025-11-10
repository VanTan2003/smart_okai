import 'package:flutter/cupertino.dart';

import '../../../../utils/constanst/colors.dart';
import '../../../../utils/constanst/responsive_size.dart';
import '../../../../utils/constanst/sizes.dart';

class TRoundedContainer extends StatelessWidget {
  const TRoundedContainer({super.key,
    this.width,
    this.height,
    this.radius = TSizes.cardRadiusLg,
    this.margin,
    this.padding,
    this.child,
    this.backgroundColor = TColors.white,
    this.showBorder = false,
    this.borderColor = TColors.borderPrimary});


  final double? width;
  final double? height;
  final double radius;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final Widget? child;
  final Color backgroundColor;
  final bool showBorder;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    return Container(
    width: width != null ? TResponsiveSize.getWidth(width!) : null,
    height: height != null ? TResponsiveSize.getWidth(height!) : null,
    margin: margin,
    padding: padding,
    decoration: BoxDecoration(
      border: showBorder ? Border.all(color: borderColor): null,
      borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(radius)),
      color: backgroundColor
    ),
      child: child,
    );
  }
}
