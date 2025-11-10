import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:project_okai/features/shop/screens/product/product.dart';
import 'package:project_okai/routers/routers.dart';

import '../features/authencation/screens/forget_password/forget_password.dart';
import '../features/authencation/screens/login/login.dart';
import '../features/authencation/screens/onboarding/onboarding.dart';
import '../features/authencation/screens/singup/singup.dart';
import '../features/authencation/screens/singup/verify_email.dart';
import '../features/authencation/screens/welcome/welcome_screen.dart';
import '../features/personalization/screens/address/address.dart';
import '../features/personalization/screens/profile/profile.dart';
import '../features/personalization/screens/settings/setttings.dart';
import '../features/shop/screens/cart/cart.dart';
import '../features/shop/screens/order/order.dart';
import '../features/shop/screens/wishlist/wishlist.dart';

class AppRoutes {
  // late ProductReviewModel product123;
  static final pages = [
    GetPage(name: TRoutes.product, page: () => const ProductScreen()),
    GetPage(name: TRoutes.favourites, page: () => const FavouriteScreen()),
    GetPage(name: TRoutes.settings, page: () => const SettingScreen()),
    // GetPage(name: TRoutes.productReviews, page: () =>  ProductReviewsScreen(product: product123,)),
    GetPage(name: TRoutes.order, page: () => const OrderScreen()),
    GetPage(name: TRoutes.cart, page: () => const CartScreen()),
    GetPage(name: TRoutes.userProfile, page: () => const ProfileScreen()),
    GetPage(name: TRoutes.userAddress, page: () => const UserAddressScreen()),
    GetPage(name: TRoutes.signup, page: () => const SingupScreen()),
    GetPage(name: TRoutes.verifyEmail, page: () => const VerifyEmailScreen()),
    GetPage(name: TRoutes.signIn, page: () => const LoginScreen()),
    GetPage(name: TRoutes.forgetPassword, page: () => const ForgetPasswordScreen()),
    GetPage(name: TRoutes.onBoarding, page: () => const OnBoardingScreen()),
    GetPage(name: TRoutes.welCome, page: () => const WelcomeScreen()),
    // Add more GetPage entries as needed
  ];
}