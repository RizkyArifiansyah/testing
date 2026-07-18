import 'package:get/get.dart';

import '../controllers/app_state_controller.dart';
import '../controllers/first_controller.dart';
import '../data/services/user_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<UserService>(UserService(), permanent: true);
    Get.put<AppStateController>(AppStateController(), permanent: true);
    Get.put<FirstController>(FirstController(), permanent: true);
  }
}
