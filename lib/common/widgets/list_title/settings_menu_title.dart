import 'package:flutter/material.dart';

import '../../../utils/constanst/colors.dart';
import '../../../utils/constanst/responsive_size.dart';

class TSettingMenuTitle extends StatelessWidget {
  const TSettingMenuTitle({
    super.key,
    required this.icon,
    required this.title,
    required this.subTitle,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title, subTitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    return ListTile(
      leading: Icon(
        icon,
        size: TResponsiveSize.getSpacing(28), // Responsive icon size
        color: TColors.primary,
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontSize: TResponsiveSize.getFontSize(14), // Responsive font size
        ),
      ),
      subtitle: Text(
        subTitle,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          fontSize: TResponsiveSize.getFontSize(10), // Responsive font size
        ),
      ),
      trailing: trailing,
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(
        horizontal: TResponsiveSize.getSpacing(16), // Responsive padding
        vertical: TResponsiveSize.getSpacing(4),
      ),
    );
  }
}