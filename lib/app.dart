import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/routers/app_routers.dart';
import 'package:project_okai/utils/constanst/translation.dart';
import 'package:project_okai/utils/theme/theme.dart';

import 'bindings/general_bindings.dart';
import 'features/authencation/screens/onboarding/onboarding.dart';

class App extends StatelessWidget{
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: TAppTheme.lightTheme,
      darkTheme: TAppTheme.darkTheme,
      translations: TTranslations(),
      locale: const Locale('en', 'US'),
      fallbackLocale: const Locale('vi', 'VN'),
      home: const OnBoardingScreen(),
      initialBinding: GeneralBindings(),
      getPages: AppRoutes.pages,
      builder: (context, child) {
        return ScrollConfiguration(
          behavior: const ScrollBehavior().copyWith(overscroll: false),
          child: child!,
        );
      },
    );
  }
}