import 'package:flutter/material.dart';
import 'package:project_okai/utils/constanst/colors.dart';

class TTabBarTheme {
  TTabBarTheme._();

  static const TabBarThemeData lightTabBarTheme = TabBarThemeData(
    labelColor: TColors.primary,
    unselectedLabelColor: TColors.darkGrey,
    indicatorColor: TColors.primary,
    indicatorSize: TabBarIndicatorSize.tab,
  );

  static const TabBarThemeData darkTabBarTheme = TabBarThemeData(
    labelColor: TColors.white,
    unselectedLabelColor: TColors.darkGrey,
    indicatorColor: TColors.primary,
    indicatorSize: TabBarIndicatorSize.tab,
  );
}