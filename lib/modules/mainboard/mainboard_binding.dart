import 'package:get/get.dart';
import 'package:rankup/modules/mainboard/mainboard_controller.dart';

class MainBoardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainBoardController>(MainBoardController.new);
  }
}
