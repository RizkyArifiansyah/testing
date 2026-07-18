import 'package:get/get.dart';

import '../bindings/initial_binding.dart';
import '../bindings/third_binding.dart';
import '../ui/first/first_screen.dart';
import '../ui/second/second_screen.dart';
import '../ui/third/third_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = <GetPage<dynamic>>[
    GetPage(
      name: AppRoutes.first,
      page: () => const FirstScreen(),
      binding: InitialBinding(),
    ),
    GetPage(name: AppRoutes.second, page: () => const SecondScreen()),
    GetPage(
      name: AppRoutes.third,
      page: () => const ThirdScreen(),
      binding: ThirdBinding(),
    ),
  ];
}
