import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/first_controller.dart';

class FirstScreen extends GetView<FirstController> {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF7ED0D6), Color(0xFF3D73B3), Color(0xFF335A8A)],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - 48,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      children: [
                        const SizedBox(height: 24),
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.35),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.person_add_alt_1,
                            color: Colors.white,
                            size: 52,
                          ),
                        ),
                        const SizedBox(height: 48),
                        TextField(
                          controller: controller.nameController,
                          textInputAction: TextInputAction.next,
                          style: const TextStyle(color: Color(0xFF101330)),
                          decoration: const InputDecoration(hintText: 'Name'),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: controller.sentenceController,
                          textInputAction: TextInputAction.done,
                          style: const TextStyle(color: Color(0xFF101330)),
                          decoration: const InputDecoration(
                            hintText: 'Palindrome',
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: controller.checkPalindrome,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2D6A88),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: const Text('CHECK'),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: controller.goToSecondScreen,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2D6A88),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: const Text('NEXT'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
