import 'package:get/get.dart';

import '../controllers/users_controller.dart';

class ThirdBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<UsersController>(UsersController());
  }
}
