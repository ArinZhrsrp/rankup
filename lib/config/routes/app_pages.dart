import 'package:get/get.dart';
import 'package:rankup/modules/home/home_binding.dart';
import 'package:rankup/modules/mainboard/mainboard_binding.dart';
import 'package:rankup/modules/mainboard/mainboard_view.dart';
import 'package:rankup/modules/profile/profile_binding.dart';
import 'package:rankup/modules/rewards/rewards_binding.dart';
import 'package:rankup/modules/splash/splash_binding.dart';
import 'package:rankup/modules/splash/splash_view.dart';
import 'package:rankup/modules/tasks/tasks_binding.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const rINITIAL = Routes.rSPLASH;

  static final routes = [
    GetPage(
      name: _Paths.rSPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
      transition: Transition.zoom,
    ),
    GetPage(
      name: _Paths.rMAINBOARD,
      page: () => const MainBoardView(),
      bindings: [
        MainBoardBinding(),
        HomeBinding(),
        TasksBinding(),
        RewardsBinding(),
        ProfileBinding(),
      ],
    ),
  ];
}
