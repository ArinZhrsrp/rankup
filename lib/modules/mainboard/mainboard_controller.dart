import 'package:get/get.dart';

class MainBoardController extends GetxController {
  int selectedIndex = 0;
  int taskTaskTabIndex = 0;

  List<String> titles = ['System Status', 'Tasks', 'Rewards', 'Profile'];

  // Popup visibility and close for today flag
  bool showQuestPopup = true;
  bool closePopupForToday = false;

  // Quest progress data
  final Map<String, int> questGoals = {
    'Push-ups': 100,
    'Sit-ups': 100,
    'Squats': 100,
    'Run (km)': 10,
  };

  final Map<String, int> questProgress = {
    'Push-ups': 0,
    'Sit-ups': 0,
    'Squats': 0,
    'Run (km)': 0,
  };

  // Dummy EXP values
  int currentExp = 450;
  int maxExp = 1000;

  void onNavTapped(int index) {
    if (selectedIndex != index) {
      if (index != 1) taskTaskTabIndex = 0;
      selectedIndex = index;
      update();
    }
  }

  void closePopupOnce() {
    showQuestPopup = false;
    update();
  }

  void closePopupToday() {
    showQuestPopup = false;
    closePopupForToday = true;
    // Could store persistently if neededs
    update();
  }

  void resetPopup() {
    // For next day or testing
    closePopupForToday = false;
    showQuestPopup = true;
    update();
  }

  // Update quest progress toggle
  void toggleQuestDone(String quest) {
    if (!questProgress.containsKey(quest)) return;

    if (questProgress[quest] == questGoals[quest]) {
      questProgress[quest] = 0;
    } else {
      questProgress[quest] = questGoals[quest]!;
    }
    update();
  }

  // Get progress fraction 0-1 for a quest
  double getQuestProgressFraction(String quest) {
    if (!questProgress.containsKey(quest)) return 0;
    return questProgress[quest]! / questGoals[quest]!;
  }

  // Get total quest completion progress (average)
  double get totalProgress {
    double total = 0;
    questGoals.forEach((quest, goal) {
      final progress = questProgress[quest] ?? 0;
      total += progress / goal;
    });
    return total / questGoals.length;
  }

  double get expProgressFraction => currentExp / maxExp;
}
