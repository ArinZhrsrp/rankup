import 'package:get/get.dart';
import 'package:rankup/modules/rewards/rewards_controller.dart';

class RewardsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RewardsController>(RewardsController.new);
  }
}
