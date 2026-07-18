import 'package:get/get.dart';

class AppStateController extends GetxController {
  final userName = ''.obs;
  final selectedUserName = ''.obs;

  void setUserName(String value) {
    userName.value = value.trim();
  }

  void setSelectedUserName(String value) {
    selectedUserName.value = value.trim();
  }
}
