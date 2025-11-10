import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:project_okai/features/shop/controllers/cart_controller.dart';
import 'package:project_okai/features/shop/controllers/order_controller.dart';
import 'app.dart';
import 'data/repositories/authentication/authentication_repostitory.dart';
import 'data/repositories/user/user_repositories.dart';
import 'features/personalization/controllers/address_controller.dart';
import 'features/personalization/controllers/user_controller.dart';
import 'features/shop/controllers/checkout_controller.dart';
import 'features/shop/controllers/favourites_controller.dart';
import 'features/shop/controllers/voucher_controller.dart';
import 'firebase_options.dart';

Future<void> main() async {
  //Widgets binding
  final WidgetsBinding widgetsBinding =
  WidgetsFlutterBinding.ensureInitialized();
  //Getx Local Storage
  await GetStorage.init();

  await initializeDateFormatting('vi_VN', null);
  await initializeDateFormatting('en_US', null);
  //Await splash
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  //Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
      .then(
        (FirebaseApp value) => Get.put(AuthenticationRepository()),
  );
  Get.put(UserRepository());
  Get.put(UserController());

  Get.put(AddressController());

  Get.put(FavouritesController());
  Get.put(CartController());
  Get.put(VoucherController());
  Get.put(CheckoutController());

  Get.put(OrderController());
  runApp(const App());
}