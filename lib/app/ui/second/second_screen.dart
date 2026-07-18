import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/app_state_controller.dart';
import '../../routes/app_routes.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appStateController = Get.find<AppStateController>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Second Screen'),
        leading: IconButton(
          onPressed: Get.back,
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: Color(0xFF2D6A88),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome',
              style: TextStyle(fontSize: 16, color: Color(0xFF3A3A3A)),
            ),
            const SizedBox(height: 4),
            Obx(
              () => Text(
                appStateController.userName.value.isEmpty
                    ? 'Your Name'
                    : appStateController.userName.value,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF101330),
                ),
              ),
            ),
            const Spacer(),
            Center(
              child: Obx(
                () => Text(
                  appStateController.selectedUserName.value.isEmpty
                      ? 'Selected User Name'
                      : appStateController.selectedUserName.value,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF101330),
                  ),
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () => Get.toNamed(AppRoutes.third),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2D6A88),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text('Choose a User'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
