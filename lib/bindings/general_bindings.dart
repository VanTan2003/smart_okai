import 'package:get/get.dart';
import '../data/repositories/authentication/authentication_repostitory.dart';
import '../utils/helpers/network_manager.dart';

class GeneralBindings extends Bindings {

  @override
  void dependencies() {
    Get.put(NetworkManager());
    Get.put(AuthenticationRepository());
  }
}
