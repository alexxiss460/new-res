import 'package:get/get.dart';
import 'package:flutter_portfolio/features/home/screens/home_screen.dart';
import 'package:flutter_portfolio/features/home/controllers/home_controller.dart';

class AppRoutes {
  AppRoutes._();

  static const String home = '/';

  static final List<GetPage> pages = [
    GetPage(
      name: home,
      page: () => const HomeScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => HomeController());
      }),
    ),
  ];
}
