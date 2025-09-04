import 'package:get/get.dart';
import 'package:rankup/modules/splash/splash_binding.dart';
import 'package:rankup/modules/splash/splash_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const rINITIAL = Routes.rSPLASH;

  static final routes = [
    GetPage(
      name: _Paths.rSPLASH,
      page: () => const SplashScreenView(),
      binding: SplashBinding(),
      transition: Transition.fadeIn,
    ),
  ];
}
