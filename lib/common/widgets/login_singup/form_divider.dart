import 'package:flutter/material.dart';
import '../../../utils/constanst/colors.dart';
import '../../../utils/constanst/responsive_size.dart'; // Import TResponsiveSize
import '../../../utils/helpers/helper_functions.dart';

class TFormDivider extends StatelessWidget {
  const TFormDivider({
    super.key,
    required this.dividerText,
  });

  final String dividerText;

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    final dark = THelperFunctions.isDarkMode(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Divider(
            color: dark ? TColors.darkerGrey : TColors.grey,
            thickness: TResponsiveSize.getSpacing(0.5), // Responsive thickness
            indent: TResponsiveSize.getSpacing(60), // Responsive indent
            endIndent: TResponsiveSize.getSpacing(5), // Responsive endIndent
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: TResponsiveSize.getSpacing(8), // Spacing around text
          ),
          child: Text(
            dividerText,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              fontSize: TResponsiveSize.getFontSize(10), // Responsive font size
            ),
          ),
        ),
        Flexible(
          child: Divider(
            color: dark ? TColors.darkerGrey : TColors.grey,
            thickness: TResponsiveSize.getSpacing(0.5), // Responsive thickness
            indent: TResponsiveSize.getSpacing(5), // Responsive indent
            endIndent: TResponsiveSize.getSpacing(60), // Responsive endIndent
          ),
        ),
      ],
    );
  }
}