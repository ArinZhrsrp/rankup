import 'package:get/get.dart';
import '../mainboard/mainboard_controller.dart';

class HomeController extends GetxController {
  final MainBoardController mainBoardController =
      Get.find<MainBoardController>();

  Map<String, int> get questGoals => mainBoardController.questGoals;
  Map<String, int> get questProgress => mainBoardController.questProgress;

  // Toggle quest done state, proxy to MainBoardController
  void toggleQuestDone(String quest) {
    mainBoardController.toggleQuestDone(quest);
    update();
  }

  double getQuestProgressFraction(String quest) {
    return mainBoardController.getQuestProgressFraction(quest);
  }

  double get totalProgress => mainBoardController.totalProgress;

  int get currentExp => mainBoardController.currentExp;
  int get maxExp => mainBoardController.maxExp;

  double get expProgressFraction => mainBoardController.expProgressFraction;
}
