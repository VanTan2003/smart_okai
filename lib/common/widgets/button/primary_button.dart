import 'package:flutter/material.dart';

import '../../../utils/constanst/responsive_size.dart';
import 'button_loading.dart';

class TPrimaryButton extends StatelessWidget {
  const TPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isFullWidth = true,
    this.width = 100.0,
  });

  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool isFullWidth;
  final double width;

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    return SizedBox(
      width: isFullWidth ? double.infinity :TResponsiveSize.getWidth(width),
      child: ElevatedButton(
        onPressed: onPressed,
        child: isLoading
            ? const ButtonLoadingWidget()
            : Text(text),
      ),
    );
  }
}
