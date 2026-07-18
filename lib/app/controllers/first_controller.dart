import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/app_routes.dart';
import 'app_state_controller.dart';

class FirstController extends GetxController {
  final nameController = TextEditingController();
  final sentenceController = TextEditingController();

  final appStateController = Get.find<AppStateController>();

  @override
  void onClose() {
    nameController.dispose();
    sentenceController.dispose();
    super.onClose();
  }

  void checkPalindrome() {
    final sentence = sentenceController.text;
    final normalized = sentence.toLowerCase().replaceAll(
      RegExp(r'[^a-z0-9]'),
      '',
    );
    final reversed = normalized.split('').reversed.join();
    final isPalindrome = normalized.isNotEmpty && normalized == reversed;

    Get.defaultDialog(
      title: 'Result',
      middleText: isPalindrome ? 'isPalindrome' : 'not palindrome',
      confirm: ElevatedButton(onPressed: Get.back, child: const Text('OK')),
    );
  }

  void goToSecondScreen() {
    appStateController.setUserName(nameController.text);
    Get.toNamed(AppRoutes.second);
  }
}
