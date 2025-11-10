import 'package:flutter/material.dart';
import 'package:project_okai/utils/theme/customs_themes/text_theme.dart';
import '../constanst/colors.dart';
import 'customs_themes/appbar_theme.dart';
import 'customs_themes/bottom_sheet_theme.dart';
import 'customs_themes/checkbox_theme.dart';
import 'customs_themes/chip_theme.dart';
import 'customs_themes/elavated_button_theme.dart';
import 'customs_themes/outlined_button_theme.dart';
import 'customs_themes/text_field_theme.dart';
import 'customs_themes/tabbar_theme.dart';

class TAppTheme{
     TAppTheme._();

     static ThemeData lightTheme=ThemeData(
         useMaterial3: true,
         fontFamily: 'Urbanist',
         brightness:  Brightness.light,
         primaryColor: TColors.primary,
         scaffoldBackgroundColor: TColors.light,
         textTheme: TTextTheme.lightTextTheme,
         chipTheme: TChipTheme.lightChipTheme,
         elevatedButtonTheme:TElevatedButtonTheme.lightElevatedButtonTheme,
         appBarTheme: TAppBarTheme.lightAppBarTheme,
         checkboxTheme: TCheckboxTheme.lightCheckboxTheme,
         bottomSheetTheme: TBottomSheetTheme.lightBottomSheetTheme,
         outlinedButtonTheme: TOutlineButtonTheme.lingtOutlineButtonTheme,
         inputDecorationTheme: TTextFromFieldTheme.lingtInputDecorationTheme,
         tabBarTheme: TTabBarTheme.lightTabBarTheme,
         cardTheme: CardThemeData(
              color: TColors.cardBackground,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: TColors.grey.withOpacity(0.5))
              ),
         ),
         colorScheme: const ColorScheme.light(
              primary: TColors.primary,
              secondary: TColors.secondary,
              background: TColors.lightBackground,
              surface: TColors.cardBackground,
              error: TColors.error,
              onPrimary: TColors.white,
              onSecondary: TColors.dark,
              onBackground: TColors.dark,
              onSurface: TColors.dark,
              onError: TColors.white,
              brightness: Brightness.light,
         )
     );
     static ThemeData darkTheme=ThemeData(
         useMaterial3: true,
         fontFamily: 'Urbanist',
         brightness:  Brightness.dark,
         primaryColor: TColors.primary,
         scaffoldBackgroundColor: TColors.dark,
         textTheme: TTextTheme.darkTextTheme,
         chipTheme: TChipTheme.darkChipTheme,
         elevatedButtonTheme:TElevatedButtonTheme.darkElevatedButtonTheme,
         appBarTheme: TAppBarTheme.darkAppBarTheme,
         checkboxTheme: TCheckboxTheme.darkCheckboxTheme,
         bottomSheetTheme: TBottomSheetTheme.darkBottomSheetTheme,
         outlinedButtonTheme: TOutlineButtonTheme.darkOutlineButtonTheme,
         inputDecorationTheme: TTextFromFieldTheme.darkInputDecorationTheme,
         tabBarTheme: TTabBarTheme.darkTabBarTheme,
         cardTheme: CardThemeData(
              color: TColors.darkerGrey,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: TColors.darkGrey.withOpacity(0.5))
              ),
         ),
         colorScheme: const ColorScheme.dark(
              primary: TColors.primary,
              secondary: TColors.secondary,
              background: TColors.dark,
              surface: TColors.darkerGrey,
              error: TColors.error,
              onPrimary: TColors.white,
              onSecondary: TColors.light,
              onBackground: TColors.light,
              onSurface: TColors.light,
              onError: TColors.white,
              brightness: Brightness.dark,
         )
     );
}