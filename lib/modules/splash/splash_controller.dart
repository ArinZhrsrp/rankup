import 'dart:async';

import 'package:get/get.dart';
import 'package:rankup/config/routes/app_pages.dart';

class SplashController extends GetxController {
  bool showWelcome = false;
  bool showInit = false;
  bool showProgress = false;
  bool showVersion = false;

  @override
  void onInit() {
    super.onInit();

    Timer(const Duration(seconds: 1), () {
      showWelcome = true;
      update();
    });
  }

  void onFlickerDone() {
    Timer(const Duration(milliseconds: 200), () {
      showInit = true;
      update();
    });

    Timer(const Duration(milliseconds: 600), () {
      showProgress = true;
      update();
    });

    Timer(const Duration(milliseconds: 1200), () {
      showVersion = true;
      update();
    });
  }

  void navigateToMainboard() {
    Get.offNamed(Routes.rMAINBOARD);
  }
}
