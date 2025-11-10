import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../../utils/constanst/colors.dart';
import '../../../utils/constanst/responsive_size.dart';
import '../../../utils/constanst/sizes.dart';

class TAnimationLoaderWidget extends StatelessWidget {
  const TAnimationLoaderWidget({
    super.key,
    required this.text,
    required this.animation,
    this.showAction = false,
    this.actionText,
    this.onActionPressed,
  });

  final String text;
  final String animation;
  final bool showAction;
  final String? actionText;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            animation,
            width: TResponsiveSize.getWidth(312), // 0.8 * 390 = 312
          ),
          SizedBox(height: TResponsiveSize.getSpacing(TSizes.defaultSpace)),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: TResponsiveSize.getSpacing(24),
            ),
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: TResponsiveSize.getFontSize(14),
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: TResponsiveSize.getSpacing(TSizes.defaultSpace)),
          showAction
              ? SizedBox(
            width: TResponsiveSize.getWidth(250), // Responsive button width
            height: TResponsiveSize.getHeight(48), // Responsive button height
            child: ElevatedButton(
              onPressed: onActionPressed,
              child: Text(
                actionText!,
                style: Theme.of(context).textTheme.bodyMedium!.apply(
                  color: TColors.light,
                ).copyWith(
                  fontSize: TResponsiveSize.getFontSize(14),
                ),
              ),
            ),
          )
              : const SizedBox(),
        ],
      ),
    );
  }
}